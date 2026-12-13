import 'package:firebase_auth/firebase_auth.dart';

import 'notification_service.dart';

/// Yatra authentication service.
///
/// Provides a simple abstraction over Firebase Authentication so that the
/// UI screens do not need to communicate with Firebase directly.
///
/// Email/password is the only sign-in method: users sign up with an email
/// and password, then log in with that same account.
class AuthService {
  const AuthService();

  /// Signs in an existing user using email and password.
  ///
  /// Throws [FirebaseAuthException] when authentication fails.
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  /// Creates a new Firebase Authentication account using email and password.
  ///
  /// The [name] parameter is accepted so the UI can pass the user's name.
  /// The name itself is stored separately in the user's Firestore profile.
  ///
  /// Throws [FirebaseAuthException] when account creation fails.
  Future<void> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
          email: email.trim(),
          password: password,
        );

    // Save the user's display name in Firebase Authentication as well.
    final user = credential.user;

    if (user != null && name.trim().isNotEmpty) {
      await user.updateDisplayName(name.trim());
    }
  }

  /// Sends a verification link to the signed-in user's email.
  ///
  /// Verification is informational only; login does not require it.
  Future<void> sendEmailVerification() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user != null && !user.emailVerified) {
      await user.sendEmailVerification();
    }
  }

  /// Signs out the currently authenticated Firebase user, first removing this
  /// device's push token so the next user of the phone does not receive it.
  Future<void> signOut() async {
    await NotificationService.instance.unregister();
    await FirebaseAuth.instance.signOut();
  }
}
