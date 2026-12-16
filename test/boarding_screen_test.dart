import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/l10n/l10n.dart';
import 'package:yatra/screens/boarding/boarding_screen.dart';
import 'package:yatra/services/season_service.dart';

void main() {
  testWidgets('Mustang boarding options come from the route graph', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: BoardingScreen(
          touristType: 'Domestic Tourist',
          destination: 'Mustang',
          departureDate: DateTime(2027, 10, 1),
          returnDate: DateTime(2027, 10, 8),
          season: Season.autumn,
          suitability: Suitability.high,
          currency: 'NPR',
          budget: 200000,
          ages: const [30],
          adultCount: 1,
          childCount: 0,
          travelType: 'Solo',
          groupSize: 1,
          seasonMessage: '',
          places: const [],
        ),
      ),
    );
    await tester.pumpAndSettle();

    final boarding = find.byType(DropdownButtonFormField<String>).first;
    await tester.ensureVisible(boarding);
    await tester.tap(boarding);
    await tester.pumpAndSettle();

    for (final place in [
      'Jomsom',
      'Kagbeni',
      'Kathmandu',
      'Marpha',
      'Pokhara',
    ]) {
      expect(find.text(place), findsWidgets, reason: place);
    }
    expect(find.text('Lukla'), findsNothing);
  });
}
