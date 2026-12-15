import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/hazard_alert.dart';
import '../../services/location_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/yatra_components.dart';

/// Add or edit a landslide / disaster alert. Pops the edited [HazardAlert];
/// the list screen saves it.
class AdminHazardFormScreen extends StatefulWidget {
  const AdminHazardFormScreen({super.key, this.initial});

  final HazardAlert? initial;

  @override
  State<AdminHazardFormScreen> createState() => _AdminHazardFormScreenState();
}

const hazardTypeLabels = {
  HazardType.landslide: 'Landslide',
  HazardType.flood: 'Flood',
  HazardType.roadBlock: 'Road blocked',
  HazardType.other: 'Other disaster',
};

class _AdminHazardFormScreenState extends State<AdminHazardFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late HazardType _type = widget.initial?.type ?? HazardType.landslide;
  late HazardSeverity _severity =
      widget.initial?.severity ?? HazardSeverity.danger;
  late final _title = TextEditingController(text: widget.initial?.title);
  late final _area = TextEditingController(text: widget.initial?.area);
  late final _note = TextEditingController(text: widget.initial?.note);
  late final _lat = TextEditingController(
    text: widget.initial?.latitude?.toString(),
  );
  late final _lng = TextEditingController(
    text: widget.initial?.longitude?.toString(),
  );
  bool _locating = false;

  @override
  void dispose() {
    for (final c in [_title, _area, _note, _lat, _lng]) {
      c.dispose();
    }
    super.dispose();
  }

  double? _parse(TextEditingController c) => double.tryParse(c.text.trim());

  String? _coordinateError() {
    final hasLat = _lat.text.trim().isNotEmpty;
    final hasLng = _lng.text.trim().isNotEmpty;
    if (!hasLat && !hasLng) return null;
    final lat = _parse(_lat), lng = _parse(_lng);
    if (lat == null || lng == null) {
      return 'Enter both latitude and longitude as numbers, or leave both empty.';
    }
    if (!isInNepal(lat, lng)) {
      return 'That point is outside Nepal. Check the numbers (latitude ≈ 26–30, longitude ≈ 80–88).';
    }
    return null;
  }

  HazardAlert _build() => HazardAlert(
    id: widget.initial?.id ?? '',
    type: _type,
    severity: _severity,
    title: _title.text.trim(),
    area: _area.text.trim(),
    note: _note.text.trim(),
    latitude: _parse(_lat),
    longitude: _parse(_lng),
    active: widget.initial?.active ?? true,
    createdAt: widget.initial?.createdAt,
  );

  Future<void> _useMyLocation() async {
    setState(() => _locating = true);
    final position = await LocationService.getCurrentLocation();
    if (!mounted) return;
    setState(() => _locating = false);

    if (position == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not read your location.')),
      );
      return;
    }
    _lat.text = position.latitude.toStringAsFixed(6);
    _lng.text = position.longitude.toStringAsFixed(6);
  }

  void _preview() {
    if (_coordinateError() != null && _area.text.trim().isEmpty) return;
    launchUrl(_build().mapsUri, mode: LaunchMode.externalApplication);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(context, _build());
  }

  @override
  Widget build(BuildContext context) {
    final required = (String? v) =>
        (v == null || v.trim().isEmpty) ? 'Required' : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initial == null ? 'Report Hazard' : 'Edit Hazard'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screen),
          children: [
            DropdownButtonFormField<HazardType>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Type'),
              items: [
                for (final t in HazardType.values)
                  DropdownMenuItem(value: t, child: Text(hazardTypeLabels[t]!)),
              ],
              onChanged: (t) => setState(() => _type = t ?? _type),
            ),
            const SizedBox(height: AppSpacing.lg),
            SegmentedButton<HazardSeverity>(
              segments: const [
                ButtonSegment(
                  value: HazardSeverity.caution,
                  label: Text('Caution'),
                  icon: Icon(Icons.warning_amber),
                ),
                ButtonSegment(
                  value: HazardSeverity.danger,
                  label: Text('Danger — avoid'),
                  icon: Icon(Icons.dangerous_outlined),
                ),
              ],
              selected: {_severity},
              onSelectionChanged: (s) => setState(() => _severity = s.first),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'e.g. Landslide blocks Beni–Jomsom road',
              ),
              validator: required,
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _area,
              decoration: const InputDecoration(
                labelText: 'Location / area',
                hintText: 'e.g. Tatopani, Myagdi',
              ),
              validator: required,
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _note,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Details for travellers (optional)',
                hintText: 'Detour, expected reopening, safety advice…',
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            YatraSectionTitle(
              title: 'Map pin (optional)',
              subtitle:
                  'Without a pin, travellers get a map search for the area.',
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _lat,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: 'Latitude'),
                    validator: (_) => _coordinateError(),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: TextFormField(
                    controller: _lng,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(labelText: 'Longitude'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.md,
              children: [
                OutlinedButton.icon(
                  onPressed: _locating ? null : _useMyLocation,
                  icon: const Icon(Icons.my_location),
                  label: Text(_locating ? 'Locating…' : 'Use my location'),
                ),
                OutlinedButton.icon(
                  onPressed: _preview,
                  icon: const Icon(Icons.map_outlined),
                  label: const Text('Check in Google Maps'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),
            YatraPrimaryButton(
              label: widget.initial == null ? 'Publish Alert' : 'Save Alert',
              icon: Icons.campaign_outlined,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
