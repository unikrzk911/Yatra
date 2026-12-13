import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/services/season_service.dart';

String _season(int month) => SeasonService.analyze(
  destination: 'Pokhara',
  departureDate: DateTime(2027, month, 15),
).season;

void main() {
  test('months map to Nepal seasons at every boundary', () {
    expect(_season(2), 'Winter');
    expect(_season(3), 'Spring');
    expect(_season(5), 'Spring');
    expect(_season(6), 'Monsoon');
    expect(_season(8), 'Monsoon');
    expect(_season(9), 'Autumn');
    expect(_season(11), 'Autumn');
    expect(_season(12), 'Winter');
    expect(_season(1), 'Winter');
  });

  test('Mustang in the monsoon is less suitable', () {
    final result = SeasonService.analyze(
      destination: 'Mustang',
      departureDate: DateTime(2027, 7, 1),
    );
    expect(result.suitability, 'Less Suitable');
  });

  test('Mustang in autumn is highly suitable', () {
    final result = SeasonService.analyze(
      destination: 'Mustang',
      departureDate: DateTime(2027, 10, 1),
    );
    expect(result.suitability, 'Highly Suitable');
  });
}
