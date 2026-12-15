import 'package:cloud_firestore/cloud_firestore.dart';

/// Kinds of travel hazard an admin can report.
enum HazardType { landslide, flood, roadBlock, other }

enum HazardSeverity { caution, danger }

/// A landslide, flood or other disaster at a location, reported by an admin
/// (`hazards/{id}`) and shown to travellers while [active].
class HazardAlert {
  const HazardAlert({
    this.id = '',
    required this.type,
    required this.severity,
    required this.title,
    required this.area,
    this.note = '',
    this.latitude,
    this.longitude,
    this.active = true,
    this.createdAt,
  });

  final String id;
  final HazardType type;
  final HazardSeverity severity;
  final String title;

  /// Human-readable place, e.g. "Beni–Jomsom road near Tatopani".
  final String area;
  final String note;
  final double? latitude;
  final double? longitude;
  final bool active;
  final DateTime? createdAt;

  bool get hasCoordinates => latitude != null && longitude != null;

  /// Google Maps link: the exact pin when known, otherwise a search by area.
  Uri get mapsUri => Uri.https('www.google.com', '/maps/search/', {
    'api': '1',
    'query': hasCoordinates ? '$latitude,$longitude' : '$area, Nepal',
  });

  HazardAlert copyWith({String? id, bool? active}) => HazardAlert(
    id: id ?? this.id,
    type: type,
    severity: severity,
    title: title,
    area: area,
    note: note,
    latitude: latitude,
    longitude: longitude,
    active: active ?? this.active,
    createdAt: createdAt,
  );

  Map<String, dynamic> toMap() => {
    'type': type.name,
    'severity': severity.name,
    'title': title,
    'area': area,
    'note': note,
    'latitude': latitude,
    'longitude': longitude,
    'active': active,
  };

  factory HazardAlert.fromMap(String id, Map<String, dynamic> data) {
    T byName<T extends Enum>(List<T> values, Object? name, T fallback) =>
        values.where((v) => v.name == name).firstOrNull ?? fallback;
    double? number(Object? v) => v is num ? v.toDouble() : null;
    final created = data['createdAt'];

    return HazardAlert(
      id: id,
      type: byName(HazardType.values, data['type'], HazardType.other),
      severity: byName(
        HazardSeverity.values,
        data['severity'],
        HazardSeverity.caution,
      ),
      title: data['title'] as String? ?? '',
      area: data['area'] as String? ?? '',
      note: data['note'] as String? ?? '',
      latitude: number(data['latitude']),
      longitude: number(data['longitude']),
      active: data['active'] as bool? ?? false,
      createdAt: created is Timestamp ? created.toDate() : null,
    );
  }
}

/// Rough bounding box of Nepal, used to catch swapped or mistyped coordinates.
bool isInNepal(double lat, double lng) =>
    lat >= 26.3 && lat <= 30.5 && lng >= 80.0 && lng <= 88.3;
