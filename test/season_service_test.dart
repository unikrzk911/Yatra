import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/services/season_service.dart';

Season _season(int month) => SeasonService.analyze(
  destination: 'Pokhara',
  departureDate: DateTime(2027, month, 15),
).season;

void main() {
  test('months map to Nepal seasons at every boundary', () {
    expect(_season(2), Season.winter);
    expect(_season(3), Season.spring);
    expect(_season(5), Season.spring);
    expect(_season(6), Season.monsoon);
    expect(_season(8), Season.monsoon);
    expect(_season(9), Season.autumn);
    expect(_season(11), Season.autumn);
    expect(_season(12), Season.winter);
    expect(_season(1), Season.winter);
  });

  test('Mustang in the monsoon is less suitable', () {
    final result = SeasonService.analyze(
      destination: 'Mustang',
      departureDate: DateTime(2027, 7, 1),
    );
    expect(result.suitability, Suitability.less);
  });

  test('Mustang in autumn is highly suitable', () {
    final result = SeasonService.analyze(
      destination: 'Mustang',
      departureDate: DateTime(2027, 10, 1),
    );
    expect(result.suitability, Suitability.high);
  });
}
