import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/widgets/trip_progress.dart';

void main() {
  final start = DateTime(2027, 10, 1);
  final end = DateTime(2027, 10, 5); // 5 days inclusive
  TripProgress at(int y, int m, int d, [int h = 12]) =>
      TripProgress.of(start, end, DateTime(y, m, d, h));

  test('before the trip counts days until start', () {
    final p = at(2027, 9, 28);
    expect(p.upcoming, isTrue);
    expect(p.daysUntilStart, 3);
    expect(p.fraction, 0);
    expect(at(2027, 9, 30, 23).daysUntilStart, 1);
  });

  test('first and last day', () {
    final first = at(2027, 10, 1, 0);
    expect(first.inProgress, isTrue);
    expect(first.currentDay, 1);
    expect(first.daysLeft, 4);

    final last = at(2027, 10, 5, 23);
    expect(last.currentDay, 5);
    expect(last.daysLeft, 0);
    expect(last.fraction, 1);
  });

  test('after the trip is finished', () {
    final p = at(2027, 10, 6);
    expect(p.finished, isTrue);
    expect(p.fraction, 1);
  });

  test('one-day trip', () {
    final p = TripProgress.of(start, start, DateTime(2027, 10, 1, 18));
    expect(p.totalDays, 1);
    expect(p.currentDay, 1);
    expect(p.daysLeft, 0);
  });
}
