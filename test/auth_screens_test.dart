import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/l10n/l10n.dart';
import 'package:yatra/screens/auth/login_screen.dart';

Widget _app(Locale locale) => MaterialApp(
  locale: locale,
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: LoginScreen(
    profileLoader: () async => null,
    authenticate: (_, _) async {},
  ),
);

void main() {
  testWidgets('login offers email sign-in only', (tester) async {
    await tester.pumpWidget(_app(const Locale('en')));

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.textContaining('Continue with'), findsNothing);
  });

  testWidgets('login is translated to Nepali', (tester) async {
    await tester.pumpWidget(_app(const Locale('ne')));

    expect(find.text('फेरि स्वागत छ'), findsOneWidget);
    expect(find.text('इमेल'), findsOneWidget);
    expect(find.text('Welcome back'), findsNothing);
  });

  test('profile language maps to a locale', () {
    expect(localeForLanguage('नेपाली'), const Locale('ne'));
    expect(localeForLanguage('English'), const Locale('en'));
    expect(localeForLanguage(null), const Locale('en'));
  });
}
