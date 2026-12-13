import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/services/exchange_rate_service.dart';
import 'package:yatra/services/trip_cost_estimator.dart';

void main() {
  tearDown(TripCostEstimator.resetRates);

  test('API rates are inverted to NPR per unit', () {
    final rates = ExchangeRateService.nprRatesFromApi({
      'result': 'success',
      'base_code': 'NPR',
      'rates': {'NPR': 1, 'USD': 0.0075, 'EUR': 0, 'JPY': 1.1},
    });

    expect(rates['USD'], closeTo(133.33, 0.01));
    expect(rates.containsKey('EUR'), isFalse, reason: 'zero is rejected');
    expect(rates.containsKey('JPY'), isFalse, reason: 'not offered');
  });

  test('malformed responses yield nothing', () {
    expect(ExchangeRateService.nprRatesFromApi(null), isEmpty);
    expect(ExchangeRateService.nprRatesFromApi({'result': 'error'}), isEmpty);
    expect(
      ExchangeRateService.nprRatesFromApi({
        'result': 'success',
        'base_code': 'USD',
        'rates': {'USD': 1},
      }),
      isEmpty,
    );
  });

  test('updated rates drive conversions; NPR stays 1', () {
    TripCostEstimator.updateRates({'USD': 150, 'NPR': 99});
    expect(TripCostEstimator.toNpr(2, 'USD'), 300);
    expect(TripCostEstimator.toNpr(5, 'NPR'), 5);
  });
}
