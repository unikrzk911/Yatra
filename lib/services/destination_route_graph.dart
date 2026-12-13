import '../models/travel_route_model.dart';

/// Every place a journey can start from or pass through.
const List<String> kRouteLocations = [
  'Kathmandu',
  'Pokhara',
  'Chitwan',
  'Jomsom',
  'Marpha',
  'Kagbeni',
  'Muktinath',
  'Mustang',
  'Lukla',
  'Namche Bazaar',
  'Ghandruk',
  'Poon Hill',
  'Annapurna',
  'Everest',
  'Tansen',
  'Rasuwa',
];

/// For each destination, which places lead onward to which other places.
const Map<String, Map<String, List<String>>> kDestinationRoutes = {
  'Mustang': {
    'Kathmandu': ['Pokhara', 'Jomsom', 'Kagbeni', 'Mustang'],
    'Pokhara': ['Jomsom', 'Kagbeni', 'Mustang'],
    'Jomsom': ['Marpha', 'Kagbeni', 'Mustang'],
    'Marpha': ['Kagbeni', 'Mustang'],
    'Kagbeni': ['Muktinath', 'Mustang'],
  },
  'Annapurna': {
    'Kathmandu': ['Pokhara', 'Ghandruk', 'Poon Hill', 'Annapurna'],
    'Pokhara': ['Ghandruk', 'Poon Hill', 'Annapurna'],
    'Ghandruk': ['Poon Hill', 'Annapurna'],
    'Poon Hill': ['Annapurna'],
  },
  'Everest': {
    'Kathmandu': ['Lukla', 'Namche Bazaar', 'Everest'],
    'Lukla': ['Namche Bazaar', 'Everest'],
    'Namche Bazaar': ['Everest'],
  },
  'Pokhara': {
    'Kathmandu': ['Pokhara'],
    'Chitwan': ['Pokhara'],
    'Tansen': ['Pokhara'],
  },
  'Chitwan': {
    'Kathmandu': ['Chitwan'],
    'Pokhara': ['Chitwan'],
    'Tansen': ['Chitwan'],
  },
  'Kathmandu': {
    'Pokhara': ['Kathmandu'],
    'Chitwan': ['Kathmandu'],
    'Tansen': ['Kathmandu'],
    'Rasuwa': ['Kathmandu'],
    'Lukla': ['Kathmandu'],
  },
  'Tansen': {
    'Kathmandu': ['Tansen'],
    'Pokhara': ['Tansen'],
    'Chitwan': ['Tansen'],
  },
};

/// The outgoing-journey route graph for one [destination].
///
/// Pure logic extracted from the boarding screen so it can be tested without
/// widgets: which boarding points can reach the destination, and which stops
/// are valid next from a given place.
class DestinationRouteGraph {
  const DestinationRouteGraph(
    this.destination, {
    this.routes = kDestinationRoutes,
    this.locations = kRouteLocations,
  });

  final String destination;
  final Map<String, Map<String, List<String>>> routes;
  final List<String> locations;

  static String normalize(String value) => value.trim().toLowerCase();

  static bool _same(String a, String b) => normalize(a) == normalize(b);

  /// The route map for [destination], matched case-insensitively.
  Map<String, List<String>> get routeMap {
    final exact = routes[destination.trim()];
    if (exact != null) return exact;

    for (final entry in routes.entries) {
      if (_same(entry.key, destination)) return entry.value;
    }

    return const {};
  }

  /// Whether [start] can reach [destination] by following the route map.
  bool canReach(String start) {
    final map = routeMap;
    final visited = <String>{};
    final queue = <String>[start];

    while (queue.isNotEmpty) {
      final current = queue.removeAt(0);

      if (_same(current, destination)) return true;
      if (!visited.add(normalize(current))) continue;

      for (final location in map[current] ?? const <String>[]) {
        if (!visited.contains(normalize(location))) queue.add(location);
      }
    }

    return false;
  }

  /// Places a journey to [destination] can start from, sorted.
  List<String> get boardingPoints {
    return [
      for (final location in locations)
        if (!_same(location, destination) && canReach(location)) location,
    ]..sort();
  }

  /// Valid next stops from [current], excluding places already on
  /// [usedSegments] and anything that cannot still reach [destination].
  List<String> nextFrom(String current, List<RouteSegment> usedSegments) {
    final possible = <String>[...(routeMap[current] ?? const <String>[])];

    // Fall back to a direct hop when the map has no onward entry.
    if (!_same(current, destination) && canReach(current) && possible.isEmpty) {
      possible.add(
        locations.firstWhere(
          (location) => _same(location, destination),
          orElse: () => destination,
        ),
      );
    }

    possible.removeWhere(
      (location) =>
          _same(location, current) ||
          usedSegments.any(
            (segment) =>
                _same(segment.from, location) || _same(segment.to, location),
          ) ||
          !canReach(location),
    );

    return possible;
  }
}
