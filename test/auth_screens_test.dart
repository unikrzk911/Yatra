import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/screens/auth/login_screen.dart';

void main() {
  testWidgets('login offers email sign-in only', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: LoginScreen(
          profileLoader: () async => null,
          authenticate: (_, _) async {},
        ),
      ),
    );

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.textContaining('Continue with'), findsNothing);
    expect(find.textContaining('or continue with'), findsNothing);
  });
}
