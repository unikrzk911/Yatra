part of 'boarding_screen.dart';

// ============================================================
// LOCAL TRANSPORTATION MODEL
// ============================================================

class _LocalTransportationOption {
  final String name;
  final IconData icon;
  final String description;
  final String details;

  const _LocalTransportationOption({
    required this.name,
    required this.icon,
    required this.description,
    required this.details,
  });
}

// ============================================================
// EXPLORATION DAYS STEPPER
// ============================================================

class _ExplorationDayStepper extends StatelessWidget {
  final String stop;
  final int days;
  final ValueChanged<int> onChanged;

  const _ExplorationDayStepper({
    required this.stop,
    required this.days,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    final canDecrease = days > 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(stop, style: textTheme.titleSmall),
                Text(
                  days == 1
                      ? '1 day of exploration'
                      : '$days days of exploration',
                  style: AppType.caption,
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: canDecrease ? () => onChanged(days - 1) : null,
            icon: Icon(
              Icons.remove_circle_outline,
              color: canDecrease ? scheme.primary : scheme.outlineVariant,
            ),
          ),
          SizedBox(
            width: 28,
            child: Text(
              '$days',
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          IconButton(
            onPressed: days >= 14 ? null : () => onChanged(days + 1),
            icon: Icon(
              Icons.add_circle_outline,
              color: days >= 14 ? scheme.outlineVariant : scheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ROUTE COST SUMMARY
// ============================================================

class _RouteCostSummaryCard extends StatelessWidget {
  final TripCostEstimate estimate;
  final BudgetVerdict verdict;
  final TravelRoute route;
  final double budget;
  final String currency;
  final int adultCount;
  final int childCount;

  /// True when the budget cannot cover even the no-frills minimum trip cost.
  /// Such a trip must not continue to the recommendation step.
  final bool blocksTrip;

  const _RouteCostSummaryCard({
    required this.estimate,
    required this.verdict,
    required this.route,
    required this.budget,
    required this.currency,
    required this.adultCount,
    required this.childCount,
    this.blocksTrip = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final isInsufficient = blocksTrip || verdict == BudgetVerdict.insufficient;
    final accent = isInsufficient ? AppColors.danger : AppColors.success;

    final segments = route.completeSegments;

    final budgetNpr = TripCostEstimator.toNpr(budget, currency);
    final budgetDisplay = TripCostEstimator.formatInCurrency(
      budgetNpr,
      currency,
    );

    final message = blocksTrip
        ? TripCostEstimator.minimumShortfallMessage(
            budgetNpr: budgetNpr,
            estimate: estimate,
            currency: currency,
          )
        : TripCostEstimator.verdictMessage(
            verdict: verdict,
            budgetNpr: budgetNpr,
            estimate: estimate,
            currency: currency,
            adultCount: adultCount,
            childCount: childCount,
          );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: accent.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Route Cost Summary', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.md),
          if (segments.isNotEmpty) ...[
            ...segments.map(
              (segment) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${segment.from} → ${segment.to} '
                        '(${segment.transportation})',
                        style: textTheme.bodySmall,
                      ),
                    ),
                    Text(
                      TripCostEstimator.formatNprAmount(
                        TripCostEstimator.transportCostForMode(
                          segment.transportation,
                        ),
                      ),
                      style: AppType.bodyEmphasis.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          Row(
            children: [
              Expanded(
                child: Text(
                  'Transport total',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                TripCostEstimator.formatNprAmount(estimate.transport),
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Estimated trip total',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                TripCostEstimator.formatNprAmount(estimate.total),
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Your budget',
                  style: textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                budgetDisplay,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                ),
              ),
            ],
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
                      message,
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
