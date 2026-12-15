import 'package:flutter/material.dart';

import '../../models/hazard_alert.dart';
import '../../services/hazard_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/yatra_components.dart';
import 'admin_hazard_form_screen.dart';

/// Admin list of landslide / disaster alerts. Active alerts are shown to
/// travellers on the home screen; switching one off resolves it.
class AdminHazardListScreen extends StatefulWidget {
  const AdminHazardListScreen({super.key, this.service});

  final HazardService? service;

  @override
  State<AdminHazardListScreen> createState() => _AdminHazardListScreenState();
}

class _AdminHazardListScreenState extends State<AdminHazardListScreen> {
  late final HazardService _service = widget.service ?? HazardService();
  List<HazardAlert>? _alerts;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final alerts = await _service.getAlerts(activeOnly: false);
      if (mounted) {
        setState(() {
          _alerts = alerts;
          _error = null;
        });
      }
    } catch (e) {
      debugPrint('Hazard load failed: $e');
      if (mounted) setState(() => _error = 'Could not load alerts.');
    }
  }

  Future<void> _run(Future<void> Function() action, String done) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await action();
      messenger.showSnackBar(SnackBar(content: Text(done)));
      await _load();
    } catch (e) {
      debugPrint('Hazard write failed: $e');
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not save. Please try again.')),
      );
    }
  }

  Future<void> _edit([HazardAlert? alert]) async {
    final result = await Navigator.push<HazardAlert>(
      context,
      MaterialPageRoute(builder: (_) => AdminHazardFormScreen(initial: alert)),
    );
    if (result == null || !mounted) return;
    await _run(
      () => _service.save(result),
      alert == null ? 'Alert published.' : 'Alert updated.',
    );
  }

  @override
  Widget build(BuildContext context) {
    final alerts = _alerts;

    return Scaffold(
      appBar: AppBar(title: const Text('Hazard Alerts')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(),
        icon: const Icon(Icons.add_alert_outlined),
        label: const Text('Report hazard'),
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: _error != null
            ? ListView(
                children: [
                  YatraEmptyState(icon: Icons.cloud_off, message: _error!),
                ],
              )
            : alerts == null
            ? const Center(child: CircularProgressIndicator())
            : alerts.isEmpty
            ? ListView(
                children: const [
                  YatraEmptyState(
                    icon: Icons.verified_outlined,
                    message: 'No hazards reported.',
                    hint:
                        'Report landslides, floods or blocked roads so '
                        'travellers can avoid them.',
                  ),
                ],
              )
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screen,
                  AppSpacing.screen,
                  AppSpacing.screen,
                  96,
                ),
                itemCount: alerts.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppSpacing.md),
                itemBuilder: (context, i) => _tile(alerts[i]),
              ),
      ),
    );
  }

  Widget _tile(HazardAlert a) {
    final color = a.severity == HazardSeverity.danger
        ? AppColors.danger
        : AppColors.warning;

    return YatraCard(
      child: InkWell(
        onTap: () => _edit(a),
        child: Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: a.active ? color : null),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(a.title, style: AppType.bodyEmphasis),
                  Text(
                    '${hazardTypeLabels[a.type]} · ${a.area}'
                    '${a.active ? '' : ' · resolved'}',
                    style: AppType.caption,
                  ),
                ],
              ),
            ),
            Switch(
              value: a.active,
              onChanged: (on) => _run(
                () => _service.setActive(a.id, on),
                on ? 'Alert re-opened.' : 'Alert resolved.',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
