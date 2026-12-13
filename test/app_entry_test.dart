import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/models/user_profile.dart';
import 'package:yatra/services/app_entry.dart';

UserProfile _profile({String role = kTouristRole, String? touristType}) =>
    UserProfile(
      uid: 'u1',
      name: 'Test',
      email: 't@example.com',
      role: role,
      touristType: touristType,
    );

void main() {
  group('resolveAppEntry', () {
    test('no profile is signed out', () {
      expect(resolveAppEntry(null), AppEntry.signedOut);
    });

    test('admin goes to admin root even without a tourist type', () {
      expect(resolveAppEntry(_profile(role: kAdminRole)), AppEntry.adminRoot);
    });

    test('tourist without a tourist type is onboarded', () {
      expect(resolveAppEntry(_profile()), AppEntry.touristOnboarding);
      expect(
        resolveAppEntry(_profile(touristType: '   ')),
        AppEntry.touristOnboarding,
      );
    });

    test('complete tourist goes home', () {
      expect(
        resolveAppEntry(_profile(touristType: 'Domestic Tourist')),
        AppEntry.touristHome,
      );
    });

    test('a role that only looks like admin is not admin', () {
      expect(
        resolveAppEntry(
          _profile(role: 'Admin', touristType: 'Domestic Tourist'),
        ),
        AppEntry.touristHome,
      );
    });
  });
}
