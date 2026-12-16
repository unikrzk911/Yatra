// Pins the English output of SeasonService + RecommendationService across a
// matrix of real inputs, so refactors can prove they changed nothing.
//
// Regenerate after an intended change:
//   flutter test test/recommendation_characterization_test.dart --dart-define=UPDATE_GOLDEN=true
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/l10n/l10n.dart';
import 'package:yatra/models/travel_route_model.dart';
import 'package:yatra/services/recommendation_service.dart';
import 'package:yatra/services/season_service.dart';

const _goldenPath = 'test/goldens/recommendation_matrix.json';
const _update = bool.fromEnvironment('UPDATE_GOLDEN');

Map<String, Object?> _case({
  required String destination,
  required int month,
  required String touristType,
  required String travelType,
  required List<int> childAges,
}) {
  final season = SeasonService.analyze(
    destination: destination,
    departureDate: DateTime(2026, month, 10),
  );
  final from = destination == 'Kathmandu' ? 'Pokhara' : 'Kathmandu';
  final route = TravelRoute(
    boardingPoint: from,
    destination: destination,
    segments: [
      RouteSegment(from: from, to: destination, transportation: 'Bus'),
    ],
  );
  final adults = travelType == 'Solo' ? 1 : 2;
  final result = RecommendationService.generate(
    touristType: touristType,
    destination: destination,
    season: season.season,
    suitability: season.suitability,
    budget: 150000,
    currency: 'NPR',
    ages: [for (var i = 0; i < adults; i++) 35, ...childAges],
    travelType: travelType,
    groupSize: adults + childAges.length,
    adultCount: adults,
    childCount: childAges.length,
    duration: 6,
    route: route,
  );

  return {
    'season': [
      appL10n.season(season.season),
      appL10n.suitability(season.suitability),
      season.message,
    ],
    'score': [result.overallScore, result.overallSuitability],
    'days': [result.minimumDays, result.maximumDays],
    'duration': [
      result.recommendedDurationTitle,
      result.recommendedDurationMessage,
      result.durationMessage,
      result.remainingDaysMessage,
    ],
    'budget': [result.budgetIsLow, result.budgetMessage],
    'reasons': result.reasons,
    'factors': result.suitabilityFactors,
    'plan': [
      for (final day in result.dayPlans)
        '${day.day}: ${day.items.map((item) => item.title).join(' | ')}',
    ],
  };
}

Map<String, Object?> _matrix() => {
  for (final destination in [
    'Kathmandu',
    'Pokhara',
    'Chitwan',
    'Mustang',
    'Everest',
    'Annapurna',
  ])
    for (final month in [4, 7, 10, 1])
      for (final touristType in ['Domestic Tourist', 'International Tourist'])
        for (final travelType in ['Solo', 'Group'])
          for (final childAges in [
            <int>[],
            [3],
            [10],
          ])
            if (!(travelType == 'Solo' && childAges.isNotEmpty))
              '$destination/$month/$touristType/$travelType/$childAges': _case(
                destination: destination,
                month: month,
                touristType: touristType,
                travelType: travelType,
                childAges: childAges,
              ),
};

void main() {
  test('recommendation output matches the recorded matrix', () {
    final actual = const JsonEncoder.withIndent(' ').convert(_matrix());
    final golden = File(_goldenPath);

    if (_update) {
      golden
        ..createSync(recursive: true)
        ..writeAsStringSync('$actual\n');
    }

    expect(golden.existsSync(), isTrue, reason: 'Run with UPDATE_GOLDEN=true');
    // Git may check the file out with CRLF on Windows.
    final expected = golden.readAsStringSync().replaceAll('\r\n', '\n');
    expect(actual, expected.trimRight());
  });
}
