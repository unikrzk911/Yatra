import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/package_model.dart';
import '../../services/firestore_booking_service.dart';
import '../../services/notification_service.dart';
import '../../services/tourist_catalog_controller.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common.dart';
import '../../widgets/sos_action.dart';
import '../../widgets/hazard_alerts_banner.dart';
import '../../widgets/yatra_components.dart';
import '../booking/my_bookings_screen.dart';
import '../offline/offline_access_screen.dart';
import '../package_details/package_details_screen.dart';
import '../plan_trip/plan_trip_screen.dart';
import '../profile/profile_screen.dart';

/// Home landing page: hero, plan-trip CTA, destination discovery and popular
/// packages. Redesigned on the central Yatra design system.
///
/// All navigation is unchanged:
///   - hero / plan CTA             -> PlanTripScreen
///   - destination card / chip     -> filters packages in place (no route)
///   - package card                -> PackageDetailsScreen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.catalog});

  /// Overrides the shared tourist catalog.
  ///
  /// Production normally leaves this null and reads the app-level
  /// [TouristCatalogScope]. Widget tests can inject a controller built on
  /// fakes instead of booting Firebase.
  final TouristCatalogController? catalog;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const String _allRegions = 'All';

  String _selectedRegion = _allRegions;

  TouristCatalogController? _scopeCatalog;
  bool _catalogLoadRequested = false;

  TouristCatalogController? get _catalog => widget.catalog ?? _scopeCatalog;

  /// The active package catalog, or an empty list before the first load.
  List<TourPackage> get _packages => _catalog?.packages ?? const [];

  List<String> get _regions => [_allRegions, ...?_catalog?.regions];

  List<TourPackage> get _visiblePackages {
    final packages = _packages;

    if (_selectedRegion == _allRegions) return packages;

    return packages
        .where((package) => package.region == _selectedRegion)
        .toList();
  }

  /// Distinct destinations (one per region) derived from real package data —
  /// never invented. Each carries the image of its first package.
  List<_Destination> get _destinations {
    final seen = <String>[];
    final result = <_Destination>[];

    final packages = _packages;

    for (final package in packages) {
      if (!seen.contains(package.region)) {
        seen.add(package.region);
        result.add(
          _Destination(
            name: package.region,
            imageUrl: package.imageUrl,
            packageCount: packages
                .where((p) => p.region == package.region)
                .length,
          ),
        );
      }
    }

    return result;
  }

  void _selectRegion(String region) {
    setState(() => _selectedRegion = region);
  }

  void _openPlanTrip() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PlanTripScreen()),
    );
  }

  void _openPackage(TourPackage package) {
    // Places are passed explicitly so the detail screen resolves its chips
    // against the same catalog snapshot the user was just looking at.
    final places = _catalog?.places ?? const [];

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PackageDetailsScreen(package: package, places: places),
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (widget.catalog == null) {
      _scopeCatalog = TouristCatalogScope.maybeOf(context);
    }

    final catalog = _catalog;

    if (catalog == null || _catalogLoadRequested) {
      return;
    }

    _catalogLoadRequested = true;

    // Booking-update push notifications for the signed-in traveller. Skipped
    // for injected test catalogs so widget tests stay off Firebase.
    if (widget.catalog == null) {
      unawaited(NotificationService.instance.register());

      // Pull every booking into the offline cache now, so trips stay
      // trackable in the mountains even if My Bookings was never opened.
      FirestoreBookingService().getCurrentUserBookings().ignore();
    }

    // Production uses the shared app-level controller and refreshes when a new
    // Home/Preview session opens so recent Admin catalog edits become visible.
    //
    // Injected test controllers keep the existing cached-load behavior.
    Future<void>.microtask(() => catalog.load(force: widget.catalog == null));
  }

  void _retry() {
    _catalog?.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final catalog = _catalog;

    if (catalog == null) {
      return _buildScaffold(null);
    }

    // Listen to the shared controller so Home rebuilds after catalog loading,
    // refreshes, admin-managed changes, or failures.
    return ListenableBuilder(
      listenable: catalog,
      builder: (context, _) {
        final child = _buildScaffold(catalog);

        // Production already has TouristCatalogScope above MaterialApp.
        // An injected catalog is mainly used by isolated widget tests, where
        // there may be no app-level scope, so publish it locally in that case.
        if (widget.catalog != null) {
          return TouristCatalogScope(controller: catalog, child: child);
        }

        return child;
      },
    );
  }

  Widget _buildScaffold(TouristCatalogController? catalog) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yatra'),
        actions: [
          const YatraSosAction(),
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: context.l10n.homeProfile,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (catalog != null && catalog.errorMessage != null)
              _CatalogErrorBanner(
                message: catalog.errorMessage!,
                onRetry: _retry,
              ),
            Expanded(
              child: catalog != null && catalog.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : RefreshIndicator(
                      onRefresh: () => _catalog?.refresh() ?? Future.value(),
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          _Hero(onPlanTrip: _openPlanTrip),
                          const SizedBox(height: AppSpacing.xl),
                          // Live alerts; skipped for injected test catalogs.
                          if (widget.catalog == null)
                            const HazardAlertsBanner(),
                          _PlanTripCard(onTap: _openPlanTrip),
                          const SizedBox(height: AppSpacing.xl),
                          _QuickActions(onPlanTrip: _openPlanTrip),
                          const SizedBox(height: AppSpacing.xxl),
                          _buildDestinationSection(),
                          const SizedBox(height: AppSpacing.xxl),
                          _buildPackagesSection(),
                          const SizedBox(height: AppSpacing.xxl),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDestinationSection() {
    final destinations = _destinations;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screen),
          child: YatraSectionTitle(
            title: context.l10n.homeExploreDestinations,
            subtitle: context.l10n.homeExploreHint,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
            itemCount: destinations.length,
            separatorBuilder: (context, index) =>
                const SizedBox(width: AppSpacing.lg),
            itemBuilder: (context, index) {
              final destination = destinations[index];
              final selected = destination.name == _selectedRegion;

              return _DestinationCard(
                destination: destination,
                selected: selected,
                onTap: () => _selectRegion(destination.name),
              );
            },
          ),
        ),
        if (destinations.isEmpty)
          YatraEmptyState(
            icon: Icons.place_outlined,
            message: context.l10n.homeNoDestinations,
          ),
      ],
    );
  }

  Widget _buildPackagesSection() {
    final packages = _visiblePackages;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.screen),
          child: YatraSectionTitle(
            title: context.l10n.homePopularPackages,
            subtitle: context.l10n.homePopularHint,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _buildRegionChips(),
        const SizedBox(height: AppSpacing.lg),
        if (packages.isEmpty)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.screen),
            child: YatraEmptyState(
              icon: Icons.luggage_outlined,
              message: context.l10n.homeNoPackages,
              hint: context.l10n.homeTryAnother,
            ),
          )
        else
          SizedBox(
            height: 330,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screen,
              ),
              itemCount: packages.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(width: AppSpacing.lg),
              itemBuilder: (context, index) {
                final package = packages[index];

                return _PackageCard(
                  package: package,
                  onTap: () => _openPackage(package),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildRegionChips() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
        itemCount: _regions.length,
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final region = _regions[index];

          return YatraChip(
            label: region == _allRegions ? context.l10n.homeAllRegions : region,
            selected: region == _selectedRegion,
            onSelected: (_) => _selectRegion(region),
            isFilter: true,
          );
        },
      ),
    );
  }
}

// ==================================================
// CATALOG ERROR BANNER
// ==================================================

/// Explains that the catalog could not be loaded and offers a retry.
///
/// A failed refresh keeps the previously loaded packages on screen, so this
/// banner is added above the content rather than replacing existing data.
class _CatalogErrorBanner extends StatelessWidget {
  const _CatalogErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.danger.withValues(alpha: 0.12),
      padding: const EdgeInsets.fromLTRB(AppSpacing.screen, 12, 12, 12),
      child: Row(
        children: [
          const Icon(Icons.cloud_off_outlined, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(message, style: const TextStyle(fontSize: 13))),
          TextButton(onPressed: onRetry, child: Text(context.l10n.commonRetry)),
        ],
      ),
    );
  }
}

// ==================================================
// HERO
// ==================================================

class _Hero extends StatelessWidget {
  final VoidCallback onPlanTrip;

  const _Hero({required this.onPlanTrip});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: 340,
      width: double.infinity,
      clipBehavior: Clip.none,
      decoration: const BoxDecoration(),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/places/AnnapurnaBaseCamp.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [scheme.primary, scheme.tertiary],
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.1),
                    Colors.black.withValues(alpha: 0.45),
                    Colors.black.withValues(alpha: 0.7),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      child: Image.asset(
                        'assets/images/yatra_logo.jpeg',
                        width: 34,
                        height: 34,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 34,
                            height: 34,
                            color: Colors.white.withValues(alpha: 0.2),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.explore,
                              color: Colors.white,
                              size: 22,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm + 2),
                    const Text(
                      'YATRA',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 3,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  context.l10n.homeHeroTitle,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  context.l10n.homeHeroSubtitle,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onPlanTrip,
                    icon: const Icon(Icons.travel_explore, size: 20),
                    label: Text(context.l10n.commonPlanYourTrip),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: scheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================
// PLAN TRIP CTA CARD
// ==================================================

class _PlanTripCard extends StatelessWidget {
  final VoidCallback onTap;

  const _PlanTripCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
      child: YatraCard(
        padding: const EdgeInsets.all(AppSpacing.xl),
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              alignment: Alignment.center,
              child: Icon(Icons.route, color: scheme.primary, size: 30),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.homePlanOwnTrip,
                    style: AppType.bodyEmphasis,
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Text(context.l10n.homePlanOwnTripHint, style: AppType.body),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: scheme.primary, size: 18),
          ],
        ),
      ),
    );
  }
}

// ==================================================
// QUICK ACTIONS
// ==================================================

class _QuickActions extends StatelessWidget {
  final VoidCallback onPlanTrip;

  const _QuickActions({required this.onPlanTrip});

  @override
  Widget build(BuildContext context) {
    final items = <(_QuickActionData, VoidCallback)>[
      (
        _QuickActionData(
          label: context.l10n.homePlanTrip,
          icon: Icons.route,
          color: AppColors.primary,
        ),
        onPlanTrip,
      ),
      (
        _QuickActionData(
          label: context.l10n.homeMyBookings,
          icon: Icons.confirmation_num_outlined,
          color: AppColors.accent,
        ),
        () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MyBookingsScreen()),
          );
        },
      ),
      (
        _QuickActionData(
          label: context.l10n.homeSos,
          icon: Icons.emergency_outlined,
          color: AppColors.danger,
        ),
        () => confirmSosAndOpen(context),
      ),
      (
        _QuickActionData(
          label: context.l10n.homeOffline,
          icon: Icons.cloud_off_outlined,
          color: AppColors.warning,
        ),
        () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const OfflineAccessScreen(),
            ),
          );
        },
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
      child: Row(
        children: [
          for (final (data, onTap) in items)
            Expanded(
              child: _QuickActionTile(data: data, onTap: onTap),
            ),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final _QuickActionData data;
  final VoidCallback onTap;

  const _QuickActionTile({required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return YatraCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.lg,
      ),
      onTap: onTap,
      child: Column(
        children: [
          Icon(data.icon, size: 26, color: data.color),
          const SizedBox(height: AppSpacing.sm),
          Text(data.label, textAlign: TextAlign.center, style: AppType.caption),
        ],
      ),
    );
  }
}

class _QuickActionData {
  final String label;
  final IconData icon;
  final Color color;

  const _QuickActionData({
    required this.label,
    required this.icon,
    required this.color,
  });
}

// ==================================================
// DESTINATION CARD
// ==================================================

class _DestinationCard extends StatelessWidget {
  final _Destination destination;
  final bool selected;
  final VoidCallback onTap;

  const _DestinationCard({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: 160,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    YatraImage(
                      imageUrl: destination.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: scheme.primaryContainer,
                          alignment: Alignment.center,
                          child: Icon(
                            Icons.landscape,
                            color: scheme.primary,
                            size: 40,
                          ),
                        );
                      },
                    ),
                    if (selected)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: scheme.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.75),
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.sm,
                            20,
                            AppSpacing.sm,
                            AppSpacing.sm,
                          ),
                          child: Text(
                            destination.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              context.l10n.homePackageCount(destination.packageCount),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================
// PACKAGE CARD
// ==================================================

class _PackageCard extends StatelessWidget {
  final TourPackage package;
  final VoidCallback onTap;

  const _PackageCard({required this.package, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: 280,
      child: YatraCard(
        padded: false,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                _CoverThumb(imageUrl: package.imageUrl),
                Positioned(
                  top: AppSpacing.sm + 2,
                  left: AppSpacing.sm + 2,
                  child: _RegionPill(region: package.region),
                ),
                Positioned(
                  top: AppSpacing.sm + 2,
                  right: AppSpacing.sm + 2,
                  child: _Rating(rating: package.rating, onDark: true),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      package.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppType.bodyEmphasis.copyWith(fontSize: 16),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      package.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today,
                          size: 15,
                          color: AppColors.onSurfaceHint,
                        ),
                        const SizedBox(width: AppSpacing.xs + 2),
                        Text(
                          context.l10n.commonDays(package.durationDays),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Flexible(
                          child: DifficultyBadge(
                            difficulty: package.difficulty,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            formatNpr(package.price),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: AppType.label.copyWith(
                              fontSize: 15,
                              color: scheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CoverThumb extends StatelessWidget {
  final String imageUrl;

  const _CoverThumb({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 150,
      width: double.infinity,
      child: YatraImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: scheme.primaryContainer,
            alignment: Alignment.center,
            child: Icon(Icons.landscape, color: scheme.primary, size: 40),
          );
        },
      ),
    );
  }
}

class _Rating extends StatelessWidget {
  final double rating;
  final bool onDark;

  const _Rating({required this.rating, this.onDark = false});

  @override
  Widget build(BuildContext context) {
    final color = onDark ? Colors.white : AppColors.onSurface;

    final shadow = onDark
        ? Colors.black.withValues(alpha: 0.4)
        : Colors.transparent;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: onDark ? 0.45 : 0.0),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, size: 14, color: Colors.amber),
          const SizedBox(width: 3),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
              shadows: [Shadow(color: shadow, blurRadius: 3)],
            ),
          ),
        ],
      ),
    );
  }
}

class _RegionPill extends StatelessWidget {
  final String region;

  const _RegionPill({required this.region});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.place, size: 13, color: Colors.white),
          const SizedBox(width: 3),
          Text(
            region,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Difficulty label with a semantic color:
/// Easy (green), Moderate (orange), Challenging (red).
class DifficultyBadge extends StatelessWidget {
  final String difficulty;

  const DifficultyBadge({super.key, required this.difficulty});

  @override
  Widget build(BuildContext context) {
    final color = difficultyColor(difficulty);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        difficulty,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _Destination {
  final String name;
  final String imageUrl;
  final int packageCount;

  const _Destination({
    required this.name,
    required this.imageUrl,
    required this.packageCount,
  });
}
