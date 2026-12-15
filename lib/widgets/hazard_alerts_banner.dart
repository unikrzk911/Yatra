import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../models/hazard_alert.dart';
import '../services/hazard_service.dart';
import '../theme/app_theme.dart';

/// Active landslide / disaster alerts for travellers. Renders nothing when
/// there are none or they cannot be loaded, so it never blocks the home screen.
class HazardAlertsBanner extends StatefulWidget {
  const HazardAlertsBanner({super.key, this.service});

  final HazardService? service;

  @override
  State<HazardAlertsBanner> createState() => _HazardAlertsBannerState();
}

class _HazardAlertsBannerState extends State<HazardAlertsBanner> {
  List<HazardAlert> _alerts = const [];

  @override
  void initState() {
    super.initState();
    (widget.service ?? HazardService())
        .getAlerts()
        .then((alerts) {
          if (mounted) setState(() => _alerts = alerts);
        })
        .catchError((Object e) {
          debugPrint('Hazard alerts unavailable: $e');
        });
  }

  @override
  Widget build(BuildContext context) {
    if (_alerts.isEmpty) return const SizedBox.shrink();
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.screen,
        0,
        AppSpacing.screen,
        AppSpacing.xl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.hazardTitle, style: AppType.bodyEmphasis),
          const SizedBox(height: AppSpacing.sm),
          for (final alert in _alerts) _AlertTile(alert: alert),
        ],
      ),
    );
  }
}

class _AlertTile extends StatelessWidget {
  const _AlertTile({required this.alert});

  final HazardAlert alert;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final danger = alert.severity == HazardSeverity.danger;
    final color = danger ? AppColors.danger : AppColors.warning;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: () =>
            launchUrl(alert.mapsUri, mode: LaunchMode.externalApplication),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                danger ? Icons.dangerous_outlined : Icons.warning_amber_rounded,
                color: color,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(alert.title, style: AppType.bodyEmphasis),
                    Text(
                      '${l10n.hazardType(alert.type)} · ${alert.area}'
                      '${danger ? ' · ${l10n.hazardAvoid}' : ''}',
                      style: AppType.caption.copyWith(color: color),
                    ),
                    if (alert.note.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(alert.note, style: AppType.caption),
                    ],
                  ],
                ),
              ),
              Icon(
                Icons.map_outlined,
                color: color,
                semanticLabel: l10n.hazardOpenMap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
