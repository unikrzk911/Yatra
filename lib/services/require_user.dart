import 'package:firebase_auth/firebase_auth.dart';

extension RequireUser on FirebaseAuth {
  /// The signed-in user; throws [StateError] when nobody is signed in.
  User requireUser() {
    final user = currentUser;

    if (user == null) {
      throw StateError('No authenticated user found.');
    }

    return user;
  }
}
