import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/screens/sos/sos_screen.dart';

void main() {
  group('buildSosMessage', () {
    test('includes a maps link when the location is known', () {
      final message = buildSosMessage(
        name: 'Asha',
        phone: '9800000000',
        emergencyContactName: 'Ram',
        emergencyContactPhone: '9811111111',
        latitude: 27.7,
        longitude: 85.3,
        destination: 'Pokhara',
      );

      expect(message, contains('SOS HELP REQUEST from Asha'));
      expect(message, contains('Emergency contact: Ram (9811111111)'));
      expect(message, contains('query=27.7,85.3'));
      expect(message, contains('My destination: Pokhara'));
    });

    test('omits the contact line and says so when location is unknown', () {
      final message = buildSosMessage(
        name: 'Asha',
        phone: '-',
        emergencyContactName: '',
        emergencyContactPhone: '',
        latitude: null,
        longitude: null,
        destination: 'Mustang',
      );

      expect(message, isNot(contains('Emergency contact')));
      expect(message, contains('could not be pinned'));
    });
  });

  group('emergency numbers', () {
    test('includes tourist police', () {
      expect(
        kNepalEmergencyNumbers.map((e) => e.number),
        containsAll(['100', '101', '102', '1144']),
      );
    });

    test('dial URI is tel: with formatting stripped', () {
      final uri = emergencyDialUri('+977 98-1111 1111');
      expect(uri.scheme, 'tel');
      expect(uri.path, '+9779811111111');
    });
  });
}
