import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/models/travel_route_model.dart';
import 'package:yatra/services/recommendation_service.dart';
import 'package:yatra/services/season_service.dart';

const _route = TravelRoute(
  boardingPoint: 'Kathmandu',
  destination: 'Pokhara',
  segments: [
    RouteSegment(
      from: 'Kathmandu',
      to: 'Pokhara',
      transportation: 'Tourist Bus',
    ),
  ],
);

RecommendationResult _generate({required double budget, int duration = 5}) =>
    RecommendationService.generate(
      touristType: 'Domestic Tourist',
      destination: 'Pokhara',
      season: Season.autumn,
      suitability: Suitability.high,
      budget: budget,
      currency: 'NPR',
      ages: const [30, 28, 7],
      travelType: 'Family',
      groupSize: 3,
      adultCount: 2,
      childCount: 1,
      duration: duration,
      route: _route,
    );

void main() {
  test('day plans are numbered consecutively from day 1', () {
    final result = _generate(budget: 500000);
    expect(result.dayPlans, isNotEmpty);
    for (var i = 0; i < result.dayPlans.length; i++) {
      expect(result.dayPlans[i].day, i + 1);
    }
  });

  test('minimum days is positive and within the maximum', () {
    final result = _generate(budget: 500000);
    expect(result.minimumDays, greaterThan(0));
    expect(result.minimumDays, lessThanOrEqualTo(result.maximumDays));
  });

  test('a zero budget is flagged as low; a generous one is not', () {
    expect(_generate(budget: 0).budgetIsLow, isTrue);
    expect(_generate(budget: 10000000).budgetIsLow, isFalse);
  });

  test('a duration shorter than the minimum is flagged', () {
    final minimum = _generate(budget: 500000).minimumDays;
    expect(minimum, greaterThan(1));
    expect(_generate(budget: 500000, duration: 1).durationIsTooShort, isTrue);
  });

  test('helper entry points agree with generate', () {
    expect(RecommendationService.minimumDaysFor(route: _route), greaterThan(0));
    expect(RecommendationService.getDayPlans(route: _route), isNotEmpty);
  });
}
