import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/models/hazard_alert.dart';
import 'package:yatra/screens/admin/admin_hazard_form_screen.dart';

void main() {
  group('HazardAlert', () {
    test('map round trip keeps every field', () {
      const alert = HazardAlert(
        type: HazardType.roadBlock,
        severity: HazardSeverity.danger,
        title: 'Road closed',
        area: 'Tatopani',
        note: 'Use the detour',
        latitude: 28.48,
        longitude: 83.65,
      );
      final back = HazardAlert.fromMap('x', alert.toMap());
      expect(back.id, 'x');
      expect(back.type, HazardType.roadBlock);
      expect(back.severity, HazardSeverity.danger);
      expect(back.title, 'Road closed');
      expect(back.latitude, 28.48);
      expect(back.active, isTrue);
    });

    test('unknown enum values fall back safely', () {
      final a = HazardAlert.fromMap('y', {'type': 'meteor', 'severity': '?'});
      expect(a.type, HazardType.other);
      expect(a.severity, HazardSeverity.caution);
      expect(a.active, isFalse);
    });

    test('maps link uses the pin, else searches the area', () {
      const pinned = HazardAlert(
        type: HazardType.flood,
        severity: HazardSeverity.caution,
        title: 't',
        area: 'Sauraha',
        latitude: 27.58,
        longitude: 84.49,
      );
      expect(pinned.mapsUri.queryParameters['query'], '27.58,84.49');
      const unpinned = HazardAlert(
        type: HazardType.flood,
        severity: HazardSeverity.caution,
        title: 't',
        area: 'Sauraha',
      );
      expect(unpinned.mapsUri.queryParameters['query'], 'Sauraha, Nepal');
    });

    test('Nepal bounds catch swapped coordinates', () {
      expect(isInNepal(27.7, 85.3), isTrue);
      expect(isInNepal(85.3, 27.7), isFalse);
    });
  });

  group('AdminHazardFormScreen', () {
    Future<HazardAlert?> submit(
      WidgetTester tester,
      Map<String, String> fields,
    ) async {
      HazardAlert? result;
      tester.view.physicalSize = const Size(1080, 4000);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await Navigator.push<HazardAlert>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AdminHazardFormScreen(),
                  ),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      for (final entry in fields.entries) {
        await tester.enterText(
          find.widgetWithText(TextFormField, entry.key),
          entry.value,
        );
      }
      final publish = find.text('Publish Alert');
      await tester.ensureVisible(publish);
      await tester.tap(publish);
      await tester.pumpAndSettle();
      return result;
    }

    testWidgets('requires title and area', (tester) async {
      expect(await submit(tester, {}), isNull);
      expect(find.text('Required'), findsNWidgets(2));
    });

    testWidgets('rejects a pin outside Nepal', (tester) async {
      final r = await submit(tester, {
        'Title': 'Landslide',
        'Location / area': 'Myagdi',
        'Latitude': '85.3',
        'Longitude': '27.7',
      });
      expect(r, isNull);
      expect(find.textContaining('outside Nepal'), findsOneWidget);
    });

    testWidgets('valid form returns the alert', (tester) async {
      final r = await submit(tester, {
        'Title': 'Landslide',
        'Location / area': 'Myagdi',
        'Latitude': '28.5',
        'Longitude': '83.6',
      });
      expect(r?.title, 'Landslide');
      expect(r?.latitude, 28.5);
      expect(r?.type, HazardType.landslide);
    });
  });
}
