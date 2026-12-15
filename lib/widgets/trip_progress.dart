import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';

/// Where today falls relative to a trip, in whole calendar days.
///
/// Trip length is inclusive (a 1–3 Oct trip is 3 days), matching the travel
/// dates screen.
class TripProgress {
  const TripProgress._(this.totalDays, this.daysUntilStart, this.currentDay);

  final int totalDays;

  /// > 0 before the trip starts.
  final int daysUntilStart;

  /// 1-based day of the trip while it is running, else 0.
  final int currentDay;

  bool get upcoming => daysUntilStart > 0;
  bool get finished => !upcoming && currentDay == 0;
  bool get inProgress => currentDay > 0;

  int get daysLeft => inProgress ? totalDays - currentDay : 0;

  /// Fraction of the trip completed, 0..1 (today counts as completed).
  double get fraction => finished
      ? 1
      : inProgress
      ? currentDay / totalDays
      : 0;

  factory TripProgress.of(DateTime start, DateTime end, DateTime today) {
    DateTime day(DateTime d) {
      final local = d.toLocal();
      return DateTime(local.year, local.month, local.day);
    }

    final s = day(start), e = day(end), t = day(today);
    final total = e.difference(s).inDays + 1;

    if (t.isBefore(s)) return TripProgress._(total, s.difference(t).inDays, 0);
    if (t.isAfter(e)) return TripProgress._(total, 0, 0);
    return TripProgress._(total, 0, t.difference(s).inDays + 1);
  }
}

/// Progress bar + label: "Starts in 3 days", "Day 2 of 5 · 3 days left" or
/// "Trip completed".
class TripProgressBar extends StatelessWidget {
  const TripProgressBar({
    super.key,
    required this.start,
    required this.end,
    this.today,
  });

  final DateTime start;
  final DateTime end;

  /// Injectable for tests; defaults to now.
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = TripProgress.of(start, end, today ?? DateTime.now());

    final label = p.upcoming
        ? l10n.tripStartsIn(p.daysUntilStart)
        : p.inProgress
        ? l10n.tripDayOf(p.currentDay, p.totalDays, p.daysLeft)
        : l10n.tripCompleted;

    final color = p.finished ? AppColors.success : AppColors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          child: LinearProgressIndicator(
            value: p.fraction,
            minHeight: 8,
            color: color,
            backgroundColor: color.withValues(alpha: 0.15),
            semanticsLabel: label,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: AppType.caption.copyWith(color: color)),
      ],
    );
  }
}
