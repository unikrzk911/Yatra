import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../l10n/l10n.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/yatra_components.dart';
import 'login_screen.dart';

/// Yatra Signup screen.
///
/// Uses the central design system. Email/password account creation is routed
/// through [AuthService]; social sign-up is available in the UI but will not
/// truly authenticate until Firebase/provider configuration is completed.
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final AuthService _auth = const AuthService();
  final FirestoreService _firestore = FirestoreService();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _showErrors = false;
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? get _nameError {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      return context.l10n.signupNameRequired;
    }

    if (name.length < 2) {
      return context.l10n.signupNameTooShort;
    }

    return null;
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

  String? get _confirmError {
    if (_confirmController.text.isEmpty) {
      return context.l10n.signupConfirmRequired;
    }

    if (_confirmController.text != _passwordController.text) {
      return context.l10n.signupPasswordMismatch;
    }

    return null;
  }

  bool get _isValid =>
      _nameError == null &&
      _emailError == null &&
      _passwordError == null &&
      _confirmError == null;

  Future<void> _createAccount() async {
    setState(() => _showErrors = true);

    if (!_isValid || _submitting) {
      return;
    }

    setState(() => _submitting = true);

    try {
      // ------------------------------------------------------------
      // STEP 1: Create the Firebase Authentication account.
      // ------------------------------------------------------------
      await _auth.signUpWithEmail(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      // ------------------------------------------------------------
      // STEP 2: Create the user's Firestore profile.
      //
      // Authentication has already succeeded. Therefore, if Firestore
      // has a temporary problem, we do not want to tell the user that
      // account creation failed.
      // ------------------------------------------------------------
      try {
        await _firestore.createOrUpdateUserProfile(
          name: _nameController.text.trim(),
        );

        debugPrint('Firestore user profile created successfully.');
      } catch (e) {
        debugPrint('Firestore profile creation failed: $e');
      }

      // ------------------------------------------------------------
      // STEP 3: Send a verification email, then sign out so the user
      // logs in with the account they just created. Verification is
      // not required to log in; a failed send must not fail signup.
      // ------------------------------------------------------------
      var verificationSent = true;

      try {
        await _auth.sendEmailVerification();
      } catch (e) {
        verificationSent = false;
        debugPrint('Verification email failed: $e');
      }

      await _auth.signOut();

      if (!mounted) {
        return;
      }

      // ------------------------------------------------------------
      // STEP 4: Show success message.
      // ------------------------------------------------------------
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            verificationSent
                ? context.l10n.signupVerificationSent(
                    _emailController.text.trim(),
                  )
                : context.l10n.signupCreated,
          ),
          duration: const Duration(seconds: 3),
        ),
      );

      // Give the user time to see the success message.
      await Future.delayed(const Duration(seconds: 3));

      if (!mounted) {
        return;
      }

      // ------------------------------------------------------------
      // STEP 5: Go to Login.
      // ------------------------------------------------------------
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) {
        return;
      }

      String message;

      switch (e.code) {
        case 'email-already-in-use':
          message = context.l10n.signupEmailInUse;
          break;

        case 'invalid-email':
          message = context.l10n.authEmailAddressInvalid;
          break;

        case 'weak-password':
          message = context.l10n.signupWeakPassword;
          break;

        case 'operation-not-allowed':
          message = context.l10n.signupNotEnabled;
          break;

        case 'network-request-failed':
          message = context.l10n.commonNetworkError;
          break;

        default:
          message = e.message ?? context.l10n.signupFailed;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (e) {
      if (!mounted) {
        return;
      }

      debugPrint('Unexpected signup error: $e');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.signupFailedRetry)));
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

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
                    context.l10n.signupTitle,
                    textAlign: TextAlign.center,
                    style: textTheme.headlineMedium,
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  Text(
                    context.l10n.signupSubtitle,
                    textAlign: TextAlign.center,
                    style: textTheme.bodyLarge,
                  ),

                  const SizedBox(height: AppSpacing.xxl),

                  TextField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      labelText: context.l10n.signupFullName,
                      hintText: context.l10n.signupFullNameHint,
                      prefixIcon: const Icon(Icons.person_outline),
                      errorText: _showErrors ? _nameError : null,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),

                  const SizedBox(height: AppSpacing.lg),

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
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: context.l10n.authPassword,
                      hintText: context.l10n.signupPasswordHint,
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

                  const SizedBox(height: AppSpacing.lg),

                  TextField(
                    controller: _confirmController,
                    obscureText: _obscureConfirm,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _createAccount(),
                    decoration: InputDecoration(
                      labelText: context.l10n.signupConfirmPassword,
                      hintText: context.l10n.signupConfirmHint,
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirm
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        onPressed: () =>
                            setState(() => _obscureConfirm = !_obscureConfirm),
                      ),
                      errorText: _showErrors ? _confirmError : null,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),

                  const SizedBox(height: AppSpacing.xxl),

                  YatraPrimaryButton(
                    label: _submitting
                        ? context.l10n.signupSubmitting
                        : context.l10n.signupButton,
                    icon: Icons.person_add_alt,
                    onPressed: _submitting ? null : _createAccount,
                  ),

                  const SizedBox(height: AppSpacing.xxl),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        context.l10n.signupHaveAccount,
                        style: textTheme.bodyMedium,
                      ),
                      TextButton(
                        onPressed: _submitting
                            ? null
                            : () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LoginScreen(),
                                  ),
                                );
                              },
                        child: Text(context.l10n.signupLogIn),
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
