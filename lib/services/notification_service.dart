import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';

/// Push notifications for booking updates.
///
/// The device's FCM token is stored on `users/{uid}.fcmTokens`; the
/// `notifyBookingUpdate` Cloud Function (functions/index.js) sends to those
/// tokens when an admin confirms a booking or assigns a coordinator.
class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  /// Kept for app-wide snackbars (MaterialApp.scaffoldMessengerKey).
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  /// High-importance channel so Android shows a heads-up popup. The Cloud
  /// Function and the manifest's default channel use the same id.
  static const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'booking_updates',
    'Booking updates',
    description: 'Booking confirmations and coordinator assignments',
    importance: Importance.high,
  );

  final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();
  bool _localReady = false;

  /// Creates the channel. Must run before the first push arrives, otherwise
  /// Android falls back to a silent default channel.
  Future<void> _ensureLocal() async {
    if (_localReady) return;
    await _local.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
    await _local
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
    _localReady = true;
  }

  StreamSubscription<String>? _tokenRefresh;
  StreamSubscription<RemoteMessage>? _foreground;
  String? _registeredUid;

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      FirebaseFirestore.instance.collection('users').doc(uid);

  /// Asks for permission (Android 13+) and stores this device's token for the
  /// signed-in user. Safe to call repeatedly; never throws.
  Future<void> register() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null || uid == _registeredUid) return;

    try {
      await _ensureLocal();
      final messaging = FirebaseMessaging.instance;
      final settings = await messaging.requestPermission();

      if (settings.authorizationStatus == AuthorizationStatus.denied) return;

      final token = await messaging.getToken();
      if (token == null) return;

      await _userDoc(uid).update({
        'fcmTokens': FieldValue.arrayUnion([token]),
      });
      _registeredUid = uid;

      await _tokenRefresh?.cancel();
      _tokenRefresh = messaging.onTokenRefresh.listen((fresh) {
        _userDoc(uid).update({
          'fcmTokens': FieldValue.arrayUnion([fresh]),
        });
      });

      // Android does not display FCM notifications while the app is in the
      // foreground, so post the same popup ourselves.
      await _foreground?.cancel();
      _foreground = FirebaseMessaging.onMessage.listen((message) {
        final notification = message.notification;
        if (notification == null) return;

        _local.show(
          id: message.messageId.hashCode,
          title: notification.title,
          body: notification.body,
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description,
              importance: Importance.high,
              priority: Priority.high,
            ),
          ),
        );
      });
    } catch (e) {
      debugPrint('Push notification setup failed: $e');
    }
  }

  /// Removes this device's token from the signed-in user before sign-out, so
  /// the next person on this phone does not get their notifications.
  Future<void> unregister() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    await _tokenRefresh?.cancel();
    await _foreground?.cancel();
    _tokenRefresh = null;
    _foreground = null;
    _registeredUid = null;

    if (uid == null) return;

    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token == null) return;

      await _userDoc(uid).update({
        'fcmTokens': FieldValue.arrayRemove([token]),
      });
    } catch (e) {
      debugPrint('Push token removal failed: $e');
    }
  }
}
