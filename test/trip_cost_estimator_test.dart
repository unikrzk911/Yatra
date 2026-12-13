import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/models/journey_stop_plan.dart';
import 'package:yatra/models/travel_route_model.dart';
import 'package:yatra/services/trip_cost_estimator.dart';

const _segments = [
  RouteSegment(from: 'Kathmandu', to: 'Pokhara', transportation: 'Tourist Bus'),
];

const _route = TravelRoute(
  boardingPoint: 'Kathmandu',
  destination: 'Pokhara',
  segments: _segments,
);

TripCostEstimate _estimate({
  TravelRoute route = _route,
  int adults = 2,
  int children = 0,
  List<int> childAges = const [],
}) => TripCostEstimator.estimate(
  touristType: 'Domestic Tourist',
  destination: route.destination,
  durationDays: 4,
  adultCount: adults,
  childCount: children,
  childAges: childAges,
  route: route,
);

void main() {
  group('formatting', () {
    test('NPR amounts get thousands separators', () {
      expect(TripCostEstimator.formatNprAmount(999), 'NPR 999');
      expect(TripCostEstimator.formatNprAmount(12345), 'NPR 12,345');
      expect(TripCostEstimator.formatNprAmount(1000000), 'NPR 1,000,000');
    });

    test('currency conversion round-trips through NPR', () {
      expect(TripCostEstimator.toNpr(10, 'USD'), 1330);
      expect(TripCostEstimator.formatInCurrency(1330, 'USD'), 'USD 10');
      expect(TripCostEstimator.toNpr(10, 'XYZ'), 10);
    });
  });

  test('childAgesFrom takes ages after the adults and drops invalid ones', () {
    expect(
      TripCostEstimator.childAgesFrom(
        ages: [35, 33, 8, 0, 16],
        adultCount: 2,
        childCount: 3,
      ),
      [8, 16],
    );
    expect(
      TripCostEstimator.childAgesFrom(ages: [35], adultCount: 1, childCount: 0),
      isEmpty,
    );
  });

  group('estimate', () {
    test('total is transport + stay + activity without a package', () {
      final e = _estimate();
      expect(e.total, closeTo(e.transport + e.stay + e.activity, 0.001));
      expect(e.packagePrice, 0);
    });

    test('minimum never exceeds recommended', () {
      final e = _estimate(children: 1, childAges: [6]);
      expect(e.minimum, lessThanOrEqualTo(e.recommended));
    });

    test('a child raises stay cost by less than an adult does', () {
      final base = _estimate();
      final withChild = _estimate(children: 1, childAges: [6]);
      final withAdult = _estimate(adults: 3);
      expect(withChild.stay, greaterThan(base.stay));
      expect(withChild.stay, lessThan(withAdult.stay));
    });

    test('exploration days add stay but not transport', () {
      const explored = TravelRoute(
        boardingPoint: 'Kathmandu',
        destination: 'Pokhara',
        segments: _segments,
        stopPlans: [JourneyStopPlan(location: 'Pokhara', explorationDays: 2)],
      );
      final base = _estimate();
      final more = _estimate(route: explored);
      expect(more.stay, greaterThan(base.stay));
      expect(more.transport, base.transport);
    });
  });
}
