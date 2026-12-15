import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/hazard_alert.dart';

/// Reads and writes `hazards`. Travellers read active alerts; only admins can
/// write (enforced by firestore.rules).
class HazardService {
  HazardService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _hazards =>
      _firestore.collection('hazards');

  /// Newest first. [activeOnly] is what travellers see.
  Future<List<HazardAlert>> getAlerts({bool activeOnly = true}) async {
    final query = activeOnly
        ? _hazards.where('active', isEqualTo: true)
        : _hazards;
    final snapshot = await query.get();

    final alerts = [
      for (final doc in snapshot.docs) HazardAlert.fromMap(doc.id, doc.data()),
    ];
    alerts.sort(
      (a, b) =>
          (b.createdAt ?? DateTime(0)).compareTo(a.createdAt ?? DateTime(0)),
    );
    return alerts;
  }

  /// Creates the alert when it has no id, otherwise updates it.
  Future<void> save(HazardAlert alert) async {
    if (alert.id.isEmpty) {
      await _hazards.add({
        ...alert.toMap(),
        'createdAt': FieldValue.serverTimestamp(),
      });
    } else {
      await _hazards.doc(alert.id).update(alert.toMap());
    }
  }

  /// Resolving an alert hides it from travellers but keeps it on record.
  Future<void> setActive(String id, bool active) =>
      _hazards.doc(id).update({'active': active});
}
