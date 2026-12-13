import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/package_model.dart';
import '../../models/travel_route_model.dart';
import '../../services/season_service.dart';
import '../../services/tourist_catalog_controller.dart';
import '../../services/trip_cost_estimator.dart';
import '../../theme/app_theme.dart';
import '../../widgets/yatra_components.dart';
import '../boarding/boarding_screen.dart';

/// Trip Overview / Season Analysis — the user's review of the destination,
/// chosen transportation and season before building the route.
///
/// Redesigned on the central Yatra design system. All season calculation,
/// suitability result, constructor parameters and navigation are unchanged.
class SeasonAnalysisScreen extends StatelessWidget {
  final String touristType;
  final String destination;
  final DateTime departureDate;
  final DateTime returnDate;
  final String currency;
  final double budget;
  final List<int> ages;
  final int adultCount;
  final int childCount;
  final String travelType;
  final int groupSize;

  /// Transportation chosen on the Transportation screen. Displayed here so
  /// the Trip Overview reflects the user's selection and is forwarded on to
  /// the route builder.
  final String? selectedTransport;

  /// Package this trip was planned from (package planning flow). Carried to
  /// the Route Builder so the generated itinerary can keep the package title.
  final TourPackage? package;

  const SeasonAnalysisScreen({
    super.key,
    required this.touristType,
    required this.destination,
    required this.departureDate,
    required this.returnDate,
    required this.currency,
    required this.budget,
    required this.ages,
    required this.adultCount,
    required this.childCount,
    required this.travelType,
    required this.groupSize,
    this.selectedTransport,
    this.package,
    this.packages,
  });

  /// Overrides the package catalog used for the destination's image and title.
  ///
  /// Production reads the catalog published by the enclosing
  /// [TouristCatalogScope]; tests can pass a fixed list instead.
  final List<TourPackage>? packages;

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  int get _tripDuration => returnDate.difference(departureDate).inDays + 1;

  /// Reuses an existing package image for this destination region, if any.
  /// Returns null when no reference image exists (hero falls back to a
  /// branded gradient placeholder).
  String? _imageForDestination(BuildContext context) {
    for (final package in _packagesFor(context)) {
      if (package.region == destination) {
        return package.imageUrl;
      }
    }
    return null;
  }

  String _packageTitleForDestination(BuildContext context) {
    for (final package in _packagesFor(context)) {
      if (package.region == destination) {
        return package.title;
      }
    }
    return '';
  }

  /// The active package catalog in scope, or an injected list.
  ///
  /// Only used for presentation (a destination hero image and a package title),
  /// never for pricing: cost comes from [TripCostEstimator] and an injected
  /// package price, which stay deterministic.
  List<TourPackage> _packagesFor(BuildContext context) {
    return packages ?? TouristCatalogScope.packagesOf(context);
  }

  String _ageText(BuildContext context) {
    if (ages.isEmpty) return '—';
    if (travelType == 'Solo') return context.l10n.budgetYears(ages.first);
    return ages.join(', ');
  }

  String _formatAmount(double amount) {
    final digits = amount.toStringAsFixed(0);
    final buffer = StringBuffer();

    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }

    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final result = SeasonService.analyze(
      destination: destination,
      departureDate: departureDate,
    );

    // ==========================================
    // COST ESTIMATE
    // ==========================================
    final estimate = TripCostEstimator.estimate(
      touristType: touristType,
      destination: destination,
      durationDays: _tripDuration,
      adultCount: adultCount,
      childCount: childCount,
      childAges: TripCostEstimator.childAgesFrom(
        ages: ages,
        adultCount: adultCount,
        childCount: childCount,
      ),
      route: TravelRoute(
        boardingPoint: destination,
        destination: destination,
        segments: const [],
      ),
    );

    final budgetNpr = TripCostEstimator.toNpr(budget, currency);
    final verdict = TripCostEstimator.evaluateBudget(
      budgetNpr: budgetNpr,
      estimate: estimate,
    );

    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.seasonTitle)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.screen),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.seasonHeading,
                      style: textTheme.headlineMedium,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(context.l10n.seasonIntro, style: textTheme.bodyLarge),
                    const SizedBox(height: AppSpacing.xl),

                    _DestinationHero(
                      destination: destination,
                      packageTitle: _packageTitleForDestination(context),
                      imageUrl: _imageForDestination(context),
                      season: result.season,
                      suitability: result.suitability,
                    ),
                    const SizedBox(height: AppSpacing.xxl),

                    YatraSectionTitle(title: context.l10n.bookingTripSummary),
                    const SizedBox(height: AppSpacing.md),
                    YatraCard(
                      child: Column(
                        children: [
                          YatraInfoRow(
                            label: context.l10n.commonDestination,
                            value: destination,
                            emphasized: true,
                          ),
                          YatraInfoRow(
                            label: context.l10n.budgetTouristType,
                            value: touristType,
                          ),
                          if (selectedTransport != null &&
                              selectedTransport!.isNotEmpty)
                            YatraInfoRow(
                              label: context.l10n.commonTransportation,
                              value: selectedTransport!,
                              emphasized: true,
                            ),
                          YatraInfoRow(
                            label: context.l10n.seasonTravelDates,
                            value:
                                '${formatDate(departureDate)} – '
                                '${formatDate(returnDate)}',
                          ),
                          YatraInfoRow(
                            label: context.l10n.seasonTripDuration,
                            value: context.l10n.commonDays(_tripDuration),
                          ),
                          YatraInfoRow(
                            label: context.l10n.budgetTravelType,
                            value: context.l10n.travelType(travelType),
                          ),
                          YatraInfoRow(
                            label: context.l10n.commonAdults,
                            value: '$adultCount',
                          ),
                          YatraInfoRow(
                            label: context.l10n.commonChildren,
                            value: '$childCount',
                          ),
                          YatraInfoRow(
                            label: context.l10n.budgetTravellers,
                            value: '$groupSize',
                          ),
                          YatraInfoRow(
                            label: context.l10n.seasonAges,
                            value: _ageText(context),
                          ),
                          YatraInfoRow(
                            label: context.l10n.seasonBudget,
                            value: '$currency ${_formatAmount(budget)}',
                            emphasized: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxl),

                    YatraSectionTitle(title: context.l10n.seasonAnalysis),
                    const SizedBox(height: AppSpacing.md),
                    _SeasonCard(result: result),
                    const SizedBox(height: AppSpacing.lg),
                    _SeasonAdvisory(result: result),
                    const SizedBox(height: AppSpacing.xxl),

                    // ==========================================
                    // COST OVERVIEW
                    // ==========================================
                    YatraSectionTitle(title: context.l10n.seasonCostOverview),
                    const SizedBox(height: AppSpacing.md),
                    _TripCostCard(
                      estimate: estimate,
                      verdict: verdict,
                      budgetNpr: budgetNpr,
                      currency: currency,
                      tripDuration: _tripDuration,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    _SeasonCostNote(season: result.season),
                    const SizedBox(height: AppSpacing.xxl),

                    YatraSectionTitle(title: context.l10n.budgetTripProfile),
                    const SizedBox(height: AppSpacing.md),
                    _TripProfileGrid(
                      departureDate: departureDate,
                      returnDate: returnDate,
                      adultCount: adultCount,
                      childCount: childCount,
                      groupSize: groupSize,
                      travelType: travelType,
                      budget: budget,
                      currency: currency,
                      season: result.season,
                      scheme: scheme,
                      textTheme: textTheme,
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screen,
                AppSpacing.md,
                AppSpacing.screen,
                AppSpacing.lg,
              ),
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border(
                  top: BorderSide(
                    color: scheme.outlineVariant.withValues(alpha: 0.6),
                  ),
                ),
              ),
              child: YatraPrimaryButton(
                label: context.l10n.commonContinueToRoute,
                icon: Icons.arrow_forward,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BoardingScreen(
                        touristType: touristType,
                        destination: destination,
                        selectedTransport: selectedTransport,
                        departureDate: departureDate,
                        returnDate: returnDate,
                        season: result.season,
                        suitability: result.suitability,
                        currency: currency,
                        budget: budget,
                        ages: ages,
                        adultCount: adultCount,
                        childCount: childCount,
                        travelType: travelType,
                        groupSize: groupSize,
                        seasonMessage: result.message,
                        package: package,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================
// DESTINATION HERO
// ==================================================

class _DestinationHero extends StatelessWidget {
  final String destination;
  final String packageTitle;
  final String? imageUrl;
  final String season;
  final String suitability;

  const _DestinationHero({
    required this.destination,
    required this.packageTitle,
    required this.imageUrl,
    required this.season,
    required this.suitability,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      child: SizedBox(
        height: 200,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (imageUrl != null)
              Image.asset(
                imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    _placeholder(scheme),
              )
            else
              _placeholder(scheme),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.1),
                    Colors.black.withValues(alpha: 0.65),
                  ],
                ),
              ),
            ),
            Positioned(
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              bottom: AppSpacing.lg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (packageTitle.isNotEmpty)
                    Text(
                      packageTitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    destination,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  YatraStatusBadge(
                    label:
                        '${context.l10n.season(season)} · ${context.l10n.suitability(suitability)}',
                    color: AppColors.success,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder(ColorScheme scheme) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.primaryContainer, scheme.primary],
        ),
      ),
      alignment: Alignment.center,
      child: Icon(Icons.landscape, color: scheme.onPrimary, size: 56),
    );
  }
}

// ==================================================
// SEASON STATUS + ADVISORY
// ==================================================

class _SeasonCard extends StatelessWidget {
  final SeasonResult result;

  const _SeasonCard({required this.result});

  @override
  Widget build(BuildContext context) {
    final color = _suitabilityColor(result.suitability);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              _suitabilityIcon(result.suitability),
              color: color,
              size: 28,
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.seasonName(context.l10n.season(result.season)),
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  result.suitability,
                  style: AppType.label.copyWith(fontSize: 20, color: color),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _suitabilityColor(String suitability) {
    switch (suitability) {
      case 'Highly Suitable':
        return AppColors.success;
      case 'Suitable':
        return AppColors.primary;
      case 'Moderately Suitable':
        return AppColors.warning;
      case 'Less Suitable':
        return AppColors.danger;
      default:
        return AppColors.primary;
    }
  }

  IconData _suitabilityIcon(String suitability) {
    switch (suitability) {
      case 'Highly Suitable':
        return Icons.verified;
      case 'Suitable':
        return Icons.check_circle;
      case 'Moderately Suitable':
        return Icons.thumbs_up_down;
      case 'Less Suitable':
        return Icons.warning_amber;
      default:
        return Icons.info_outline;
    }
  }
}

class _SeasonAdvisory extends StatelessWidget {
  final SeasonResult result;

  const _SeasonAdvisory({required this.result});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final lessSuitable =
        result.suitability == 'Less Suitable' ||
        result.suitability == 'Moderately Suitable';
    final accent = lessSuitable ? AppColors.warning : AppColors.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: accent.withValues(alpha: lessSuitable ? 0.5 : 0.3),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            lessSuitable ? Icons.info_outline : Icons.tips_and_updates_outlined,
            color: accent,
            size: 22,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.seasonAdvisory, style: textTheme.titleMedium),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  result.message,
                  style: textTheme.bodyMedium?.copyWith(height: 1.5),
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
// COST OVERVIEW
// ==================================================

class _TripCostCard extends StatelessWidget {
  final TripCostEstimate estimate;
  final BudgetVerdict verdict;
  final double budgetNpr;
  final String currency;
  final int tripDuration;

  const _TripCostCard({
    required this.estimate,
    required this.verdict,
    required this.budgetNpr,
    required this.currency,
    required this.tripDuration,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final isInsufficient = verdict == BudgetVerdict.insufficient;
    final accent = isInsufficient ? AppColors.danger : AppColors.success;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: accent.withValues(alpha: isInsufficient ? 0.5 : 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.commonEstimatedCost, style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.lg),
          YatraInfoRow(
            label: context.l10n.seasonEstimatedTotal,
            value: TripCostEstimator.formatNprAmount(estimate.total),
            emphasized: true,
          ),
          YatraInfoRow(
            label: context.l10n.commonTransport,
            value: TripCostEstimator.formatNprAmount(estimate.transport),
          ),
          YatraInfoRow(
            label: context.l10n.seasonStayNights(tripDuration),
            value: TripCostEstimator.formatNprAmount(estimate.stay),
          ),
          YatraInfoRow(
            label: context.l10n.commonActivities,
            value: TripCostEstimator.formatNprAmount(estimate.activity),
          ),
          const Divider(height: AppSpacing.xl * 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                isInsufficient
                    ? Icons.warning_amber_rounded
                    : Icons.check_circle,
                color: accent,
                size: 22,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      TripCostEstimator.verdictTitle(verdict),
                      style: textTheme.titleSmall?.copyWith(
                        color: accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      TripCostEstimator.verdictMessage(
                        verdict: verdict,
                        budgetNpr: budgetNpr,
                        estimate: estimate,
                        currency: currency,
                        adultCount: 0,
                        childCount: 0,
                      ),
                      style: textTheme.bodyMedium?.copyWith(height: 1.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SeasonCostNote extends StatelessWidget {
  final String season;

  const _SeasonCostNote({required this.season});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final peak = season == 'Peak' || season == 'Monsoon';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.tips_and_updates_outlined,
            color: AppColors.primary,
            size: 22,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.seasonPricing, style: textTheme.titleSmall),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  peak
                      ? context.l10n.seasonPricingPeak(
                          context.l10n.season(season),
                        )
                      : context.l10n.seasonPricingOff(
                          context.l10n.season(season),
                        ),
                  style: textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TripProfileGrid extends StatelessWidget {
  final DateTime departureDate;
  final DateTime returnDate;
  final int adultCount;
  final int childCount;
  final int groupSize;
  final String travelType;
  final double budget;
  final String currency;
  final String season;
  final ColorScheme scheme;
  final TextTheme textTheme;

  const _TripProfileGrid({
    required this.departureDate,
    required this.returnDate,
    required this.adultCount,
    required this.childCount,
    required this.groupSize,
    required this.travelType,
    required this.budget,
    required this.currency,
    required this.season,
    required this.scheme,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    final dateRange =
        '${departureDate.day}/${departureDate.month} – '
        '${returnDate.day}/${returnDate.month}/${returnDate.year}';

    final budgetText = '$currency ${budget.toStringAsFixed(0)}';

    return LayoutBuilder(
      builder: (context, constraints) {
        // Fixed-height grid rows keep profile tiles fully visible on
        // small screens (aspect-ratio cells get too short and overflow).
        final columns = constraints.maxWidth >= 480 ? 3 : 2;

        return GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisExtent: 68,
            mainAxisSpacing: AppSpacing.md,
            crossAxisSpacing: AppSpacing.md,
          ),
          children: [
            _ProfileTile(
              icon: Icons.calendar_month,
              value: dateRange,
              label: context.l10n.seasonDates,
            ),
            _ProfileTile(
              icon: Icons.groups,
              value: context.l10n.commonTravelers(groupSize),
              label: context.l10n.commonTravelersLabel,
            ),
            _ProfileTile(
              icon: Icons.person,
              value: '$adultCount',
              label: context.l10n.commonAdults,
            ),
            _ProfileTile(
              icon: Icons.child_care,
              value: '$childCount',
              label: context.l10n.commonChildren,
            ),
            _ProfileTile(
              icon: Icons.luggage,
              value: travelType,
              label: context.l10n.commonTravelType,
            ),
            _ProfileTile(
              icon: Icons.payments,
              value: budgetText,
              label: context.l10n.seasonBudget,
            ),
            _ProfileTile(
              icon: Icons.landscape_outlined,
              value: season,
              label: context.l10n.seasonLabel,
            ),
          ],
        );
      },
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _ProfileTile({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.7)),
      ),
      child: Row(
        children: [
          Icon(icon, color: scheme.primary, size: 22),
          const SizedBox(width: AppSpacing.sm + 2),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppType.bodyEmphasis.copyWith(fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
