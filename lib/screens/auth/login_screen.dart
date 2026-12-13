import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../l10n/l10n.dart';
import '../../models/user_profile.dart';
import '../../navigation/app_entry_navigation.dart';
import '../../services/app_entry.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../services/password_reset_service.dart';
import '../../services/profile_session.dart';
import '../../theme/app_theme.dart';
import '../../widgets/yatra_components.dart';
import 'signup_screen.dart';

/// Yatra Login screen.
///
/// Uses the central design system. Email/password authentication is routed
/// through [AuthService]. After successful login, the user's tourist type
/// is checked from Firestore before deciding where to navigate.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.profileLoader, this.authenticate});

  /// Overrides how the signed-in profile is read.
  ///
  /// Production leaves this null so Firestore is used; widget tests inject a
  /// fake so no live Firebase app is required.
  final UserProfileLoader? profileLoader;

  /// Overrides the actual sign-in call.
  ///
  /// Production leaves this null so [AuthService] is used; tests inject a fake
  /// so the post-login *routing* can be verified without Firebase Auth. The
  /// routing is the part this screen is responsible for, and it is the part
  /// that must never send an admin to the tourist home.
  final Future<void> Function(String email, String password)? authenticate;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _auth = const AuthService();

  /// Resolved lazily so a screen that was given a profile loader never
  /// constructs a Firestore client, which keeps widget tests off Firebase.
  late final FirestoreService _firestoreService = FirestoreService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _showErrors = false;
  bool _submitting = false;

  UserProfileLoader? get _profileLoader => widget.profileLoader;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? get _emailError {
    final email = _emailController.text.trim();

    if (email.isEmpty) {
      return context.l10n.authEmailRequired;
    }

    final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);

    return valid ? null : context.l10n.authEmailInvalid;
  }

  String? get _passwordError {
    final password = _passwordController.text;

    if (password.isEmpty) {
      return context.l10n.authPasswordRequired;
    }

    if (password.length < 6) {
      return context.l10n.authPasswordTooShort;
    }

    return null;
  }

  bool get _isValid => _emailError == null && _passwordError == null;

  /// Decides where the user should go after successful authentication.
  ///
  /// The decision is delegated to [AppEntryNavigation], which is the same code
  /// the splash screen and the tourist-type setup use. That is what keeps the
  /// role rules in a single place: an admin goes to the admin app, a tourist
  /// without a tourist type finishes onboarding, and a complete tourist goes
  /// home. This screen has no role logic of its own.
  Future<void> _goAfterLogin() async {
    final entry = await AppEntryResolver(
      profileLoader: _loadProfile,
    ).resolveCurrentEntry(session: _session);

    if (!mounted) return;

    if (entry == AppEntry.signedOut) {
      debugPrint('Login succeeded but the profile could not be read.');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.loginProfileLoadFailed)),
      );

      return;
    }

    // Not awaited: the future completes only when the pushed route is
    // popped, so awaiting it would leave `_submitting` stuck in its
    // finally block.
    unawaited(AppEntryNavigation.goToAppEntry(context, entry));
  }

  /// Reads the profile through an injected loader when one is available, so a
  /// widget test never needs Firebase.
  Future<UserProfile?> _loadProfile() {
    final loader = _profileLoader;

    if (loader != null) return loader();

    return _firestoreService.getCurrentUserProfile();
  }

  Future<void> _login() async {
    setState(() => _showErrors = true);

    if (!_isValid || _submitting) return;

    setState(() => _submitting = true);

    try {
      final email = _emailController.text.trim();
      final password = _passwordController.text;
      final authenticate = widget.authenticate;

      if (authenticate != null) {
        await authenticate(email, password);
      } else {
        await _auth.signInWithEmail(email: email, password: password);
      }

      if (!mounted) return;

      await _goAfterLogin();
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase Auth Error Code: ${e.code}');
      debugPrint('Firebase Auth Error Message: ${e.message}');

      if (!mounted) return;

      String message;

      switch (e.code) {
        case 'invalid-credential':
          message = context.l10n.loginInvalidCredential;
          break;
        case 'user-not-found':
          message = context.l10n.loginUserNotFound;
          break;
        case 'wrong-password':
          message = context.l10n.loginWrongPassword;
          break;
        case 'invalid-email':
          message = context.l10n.authEmailAddressInvalid;
          break;
        case 'user-disabled':
          message = context.l10n.loginUserDisabled;
          break;
        default:
          message = e.message ?? context.l10n.loginFailed;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  /// The app-wide profile session, or null in an isolated widget test.
  ProfileSession? get _session => ProfileSessionScope.maybeOf(context);

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screen,
              vertical: AppSpacing.xxl,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _BrandLogo(scheme: scheme),

                  const SizedBox(height: AppSpacing.lg),

                  Text(
                    context.l10n.loginTitle,
                    textAlign: TextAlign.center,
                    style: textTheme.headlineMedium,
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  Text(
                    context.l10n.loginSubtitle,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyLarge,
                  ),

                  const SizedBox(height: AppSpacing.xxl),

                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    autocorrect: false,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: context.l10n.authEmail,
                      hintText: 'you@example.com',
                      prefixIcon: const Icon(Icons.mail_outline),
                      errorText: _showErrors ? _emailError : null,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _login(),
                    decoration: InputDecoration(
                      labelText: context.l10n.authPassword,
                      hintText: context.l10n.loginPasswordHint,
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                      errorText: _showErrors ? _passwordError : null,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => _showForgotPassword(context),
                      child: Text(context.l10n.loginForgotPassword),
                    ),
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  YatraPrimaryButton(
                    label: _submitting
                        ? context.l10n.loginSubmitting
                        : context.l10n.loginButton,
                    icon: Icons.login,
                    onPressed: _submitting ? null : _login,
                  ),

                  const SizedBox(height: AppSpacing.xxl),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Flexible so the row can shrink on a narrow device
                      // instead of overflowing.
                      Flexible(
                        child: Text(
                          context.l10n.loginNoAccount,
                          style: textTheme.bodyMedium,
                          textAlign: TextAlign.end,
                        ),
                      ),
                      TextButton(
                        onPressed: _submitting
                            ? null
                            : () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const SignupScreen(),
                                  ),
                                );
                              },
                        child: Text(context.l10n.loginSignUp),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Sends a password-reset email to the address typed in the email field.
  Future<void> _showForgotPassword(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final email = _emailController.text.trim();

    if (_emailError != null) {
      setState(() => _showErrors = true);
      messenger.showSnackBar(
        SnackBar(content: Text(context.l10n.loginResetNeedsEmail)),
      );
      return;
    }

    try {
      await const FirebasePasswordResetService().sendPasswordResetEmail(email);
      messenger.showSnackBar(
        SnackBar(content: Text(context.l10n.loginResetSent(email))),
      );
    } on FirebaseAuthException catch (e) {
      debugPrint('Password reset failed: ${e.code}');
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            e.code == 'invalid-email'
                ? context.l10n.authEmailAddressInvalid
                : context.l10n.loginResetFailed,
          ),
        ),
      );
    }
  }
}

/// Shared Yatra branding block used by the auth screens.
class _BrandLogo extends StatelessWidget {
  final ColorScheme scheme;

  const _BrandLogo({required this.scheme});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: Image.asset(
        'assets/images/yatra_logo.jpeg',
        width: 96,
        height: 96,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppRadius.xl),
            ),
            alignment: Alignment.center,
            child: Icon(Icons.explore, size: 48, color: scheme.primary),
          );
        },
      ),
    );
  }
}
