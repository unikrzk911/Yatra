import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import '../../widgets/sos_action.dart';
import '../../widgets/yatra_components.dart';

/// Offline Access — a placeholder for features that will ship with the
/// offline-sync phase. It explains the offline roadmap honestly instead of
/// pretending offline support exists today.
class OfflineAccessScreen extends StatelessWidget {
  const OfflineAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.offlineTitle),
        actions: const [YatraSosAction()],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.screen),
          children: [
            YatraCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.cloud_off_outlined, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      context.l10n.offlineIntro,
                      style: AppType.bodyEmphasis,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            YatraSectionTitle(title: context.l10n.offlineComing),
            const SizedBox(height: AppSpacing.md),

            _OfflineCard(
              icon: Icons.map_outlined,
              title: context.l10n.offlineMaps,
              description: context.l10n.offlineMapsHint,
              badge: context.l10n.offlineComingSoon,
            ),
            const SizedBox(height: AppSpacing.md),
            _OfflineCard(
              icon: Icons.route_outlined,
              title: context.l10n.offlineSavedPlans,
              description: context.l10n.offlineSavedPlansHint,
              badge: context.l10n.offlineComingSoon,
            ),
            const SizedBox(height: AppSpacing.md),
            _OfflineCard(
              icon: Icons.emergency_outlined,
              title: context.l10n.offlineSos,
              description: context.l10n.offlineSosHint,
              badge: context.l10n.offlineComingSoon,
            ),

            const SizedBox(height: AppSpacing.xl),

            YatraSectionTitle(title: context.l10n.offlineWorksToday),
            const SizedBox(height: AppSpacing.md),
            YatraCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _TodayRow(
                    icon: Icons.check_circle_outline,
                    text: context.l10n.offlineWorksMaps,
                  ),
                  _TodayRow(
                    icon: Icons.check_circle_outline,
                    text: context.l10n.offlineWorksView,
                  ),
                  _TodayRow(
                    icon: Icons.check_circle_outline,
                    text: context.l10n.offlineWorksRoute,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfflineCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String badge;

  const _OfflineCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return YatraCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 22, color: AppColors.primary),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Text(title, style: AppType.bodyEmphasis)),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(description),
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Text(
                badge,
                style: AppType.label.copyWith(color: AppColors.warning),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TodayRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _TodayRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.success),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
