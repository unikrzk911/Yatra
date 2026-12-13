import 'package:flutter_test/flutter_test.dart';
import 'package:yatra/models/travel_route_model.dart';
import 'package:yatra/services/destination_route_graph.dart';

void main() {
  const mustang = DestinationRouteGraph('Mustang');

  test(
    'boarding points are the sorted places that can reach the destination',
    () {
      expect(mustang.boardingPoints, [
        'Jomsom',
        'Kagbeni',
        'Kathmandu',
        'Marpha',
        'Pokhara',
      ]);
      expect(mustang.boardingPoints, isNot(contains('Mustang')));
      expect(mustang.boardingPoints, isNot(contains('Lukla')));
    },
  );

  test('destination is matched case-insensitively', () {
    expect(
      const DestinationRouteGraph(' mustang ').boardingPoints,
      mustang.boardingPoints,
    );
  });

  test('unknown destination has no route', () {
    const graph = DestinationRouteGraph('Atlantis');
    expect(graph.routeMap, isEmpty);
    expect(graph.boardingPoints, isEmpty);
  });

  test('next stops exclude places already on the route', () {
    final next = mustang.nextFrom('Jomsom', const [
      RouteSegment(from: 'Pokhara', to: 'Jomsom', transportation: 'Flight'),
    ]);
    expect(next, ['Marpha', 'Kagbeni', 'Mustang']);

    final afterKagbeni = mustang.nextFrom('Kagbeni', const [
      RouteSegment(from: 'Pokhara', to: 'Jomsom', transportation: 'Flight'),
      RouteSegment(from: 'Jomsom', to: 'Kagbeni', transportation: 'Jeep'),
    ]);
    // Muktinath cannot continue on to Mustang, so it is filtered out.
    expect(afterKagbeni, ['Mustang']);
  });
}
