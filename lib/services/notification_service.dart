import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

/// Push notifications for booking updates.
///
/// The device's FCM token is stored on `users/{uid}.fcmTokens`; the
/// `notifyBookingUpdate` Cloud Function (functions/index.js) sends to those
/// tokens when an admin confirms a booking or assigns a coordinator.
class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  /// Lets foreground notifications show as a snackbar on any screen.
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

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

      // The system tray only shows notifications while the app is in the
      // background; in the foreground, surface them as a snackbar.
      await _foreground?.cancel();
      _foreground = FirebaseMessaging.onMessage.listen((message) {
        final title = message.notification?.title;
        final body = message.notification?.body;
        if (title == null && body == null) return;

        messengerKey.currentState?.showSnackBar(
          SnackBar(content: Text([title, body].whereType<String>().join('\n'))),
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
