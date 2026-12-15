import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import '../../widgets/sos_action.dart';
import '../../widgets/yatra_components.dart';

/// Offline Access: guided Google Maps offline-area downloads for each
/// destination, plus the offline features still on the roadmap.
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

            const _OfflineMapsSection(),
            const SizedBox(height: AppSpacing.xl),

            YatraSectionTitle(title: context.l10n.offlineComing),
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

/// Map centre for each destination, framed so the default Google Maps
/// offline-download box covers the area travellers use.
const _offlineRegions = <({String name, double lat, double lng, int zoom})>[
  (name: 'Kathmandu', lat: 27.7172, lng: 85.3240, zoom: 12),
  (name: 'Pokhara', lat: 28.2096, lng: 83.9856, zoom: 12),
  (name: 'Chitwan', lat: 27.5291, lng: 84.3542, zoom: 11),
  (name: 'Mustang', lat: 28.8500, lng: 83.8000, zoom: 10),
  (name: 'Annapurna', lat: 28.4500, lng: 83.8200, zoom: 10),
  (name: 'Everest', lat: 27.8800, lng: 86.7800, zoom: 10),
  (name: 'Tansen', lat: 27.8673, lng: 83.5467, zoom: 12),
];

/// Google Maps link centred on a region (opens the Google Maps app).
Uri offlineRegionUri(double lat, double lng, int zoom) => Uri.https(
  'www.google.com',
  '/maps/@',
  {'api': '1', 'map_action': 'map', 'center': '$lat,$lng', 'zoom': '$zoom'},
);

class _OfflineMapsSection extends StatelessWidget {
  const _OfflineMapsSection();

  Future<void> _open(
    BuildContext context,
    double lat,
    double lng,
    int zoom,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = context.l10n.offlineMapsOpenFailed;
    final opened = await launchUrl(
      offlineRegionUri(lat, lng, zoom),
      mode: LaunchMode.externalApplication,
    );
    if (!opened) messenger.showSnackBar(SnackBar(content: Text(failed)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final steps = [
      l10n.offlineMapsStep1,
      l10n.offlineMapsStep2,
      l10n.offlineMapsStep3,
      l10n.offlineMapsStep4,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        YatraSectionTitle(
          title: l10n.offlineMapsReady,
          subtitle: l10n.offlineMapsIntro,
        ),
        const SizedBox(height: AppSpacing.md),
        YatraCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 11,
                        backgroundColor: AppColors.primary,
                        child: Text(
                          '${i + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(child: Text(steps[i])),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final r in _offlineRegions)
              ActionChip(
                avatar: const Icon(Icons.download_for_offline_outlined),
                label: Text(r.name),
                onPressed: () => _open(context, r.lat, r.lng, r.zoom),
              ),
          ],
        ),
      ],
    );
  }
}
