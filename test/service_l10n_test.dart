import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/l10n/l10n.dart';
import 'package:yatra/services/season_service.dart';
import 'package:yatra/services/trip_cost_estimator.dart';

void main() {
  tearDown(() => useAppLocale(const Locale('en')));

  test('service-generated text follows the app language', () {
    final english = TripCostEstimator.verdictTitle(BudgetVerdict.suitable);
    expect(english, 'Budget Sufficient');

    useAppLocale(const Locale('ne'));

    expect(
      TripCostEstimator.verdictTitle(BudgetVerdict.suitable),
      'बजेट पर्याप्त',
    );
    final season = SeasonService.analyze(
      destination: 'Chitwan',
      departureDate: DateTime(2026, 7, 1),
    );
    expect(season.message, appL10n.seasonMsgChitwanMonsoon);
    expect(season.message, isNot(contains('Rain')));
    // Stored values stay English so logic and Firestore keep matching.
    expect(season.suitability, 'Moderately Suitable');
  });
}
