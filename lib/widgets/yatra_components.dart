import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Compact numeric date, e.g. 7/3/2026.
String formatShortDate(DateTime date) =>
    '${date.day}/${date.month}/${date.year}';

/// An amount for an editable text field: no decimals when whole, else two.
String formatPlainAmount(double? value) {
  if (value == null) return '';

  return value == value.roundToDouble()
      ? value.toStringAsFixed(0)
      : value.toStringAsFixed(2);
}

/// Reusable, theme-aware Yatra UI components.
///
/// Keep shared pieces here instead of re-implementing styled containers,
/// buttons or headings inside each screen.

/// The prominent primary call-to-action. Full width unless [expanded] is
/// `false`.
class YatraPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expanded;

  /// Shows a progress indicator and disables the button while an async action
  /// is still in flight (e.g. persisting a booking request), so repeated
  /// taps cannot trigger the same action twice.
  final bool loading;

  const YatraPrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.expanded = true,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    final button = ElevatedButton.icon(
      onPressed: loading ? null : onPressed,
      icon: loading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2.2),
            )
          : icon != null
          ? Icon(icon, size: 20)
          : const SizedBox.shrink(),
      label: Text(label),
    );

    if (!expanded) return Align(alignment: Alignment.centerLeft, child: button);

    return SizedBox(width: double.infinity, child: button);
  }
}

/// A secondary / outlined action.
class YatraSecondaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool expanded;

  const YatraSecondaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.expanded = true,
  });

  @override
  Widget build(BuildContext context) {
    final button = icon != null
        ? OutlinedButton.icon(
            onPressed: onPressed,
            icon: Icon(icon, size: 20),
            label: Text(label),
          )
        : OutlinedButton(onPressed: onPressed, child: Text(label));

    if (!expanded) return Align(alignment: Alignment.centerLeft, child: button);

    return SizedBox(width: double.infinity, child: button);
  }
}

/// A consistent card surface.
class YatraCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool padded;

  const YatraCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
    this.padded = true,
  });

  @override
  Widget build(BuildContext context) {
    final content = padded ? Padding(padding: padding, child: child) : child;

    final card = Card(margin: EdgeInsets.zero, child: content);

    if (onTap == null) return card;

    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(onTap: onTap, child: content),
    );
  }
}

/// A section heading with optional supporting text.
class YatraSectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;

  const YatraSectionTitle({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
        ],
      ],
    );
  }
}

/// A selectable pill chip used for filters / single or multiple choice.
class YatraChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final bool isFilter;

  const YatraChip({
    super.key,
    required this.label,
    required this.selected,
    this.onSelected,
    this.isFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isFilter) {
      return FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: onSelected,
      );
    }
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
    );
  }
}

/// A tappable selection card (destination/type/option pickers).
class YatraSelectionCard extends StatelessWidget {
  final Widget child;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? leadingIcon;

  const YatraSelectionCard({
    super.key,
    required this.child,
    required this.selected,
    this.onTap,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: selected
              ? scheme.primary.withValues(alpha: 0.06)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            if (leadingIcon != null) ...[
              Icon(
                leadingIcon,
                color: selected ? scheme.primary : AppColors.onSurfaceHint,
              ),
              const SizedBox(width: AppSpacing.md),
            ],
            Expanded(child: child),
            if (selected)
              Icon(Icons.check_circle, color: scheme.primary, size: 22)
            else
              Icon(
                Icons.circle_outlined,
                color: scheme.outlineVariant,
                size: 22,
              ),
          ],
        ),
      ),
    );
  }
}

/// Label/value row used in details & summaries.
class YatraInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool emphasized;

  const YatraInfoRow({
    super.key,
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: textTheme.bodySmall)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: emphasized ? textTheme.bodyMedium : AppType.bodyEmphasis,
            ),
          ),
        ],
      ),
    );
  }
}

/// A friendly empty state placeholder.
class YatraEmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final String? hint;

  const YatraEmptyState({
    super.key,
    required this.icon,
    required this.message,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xxxl,
        horizontal: AppSpacing.xl,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 56, color: scheme.outline),
          const SizedBox(height: AppSpacing.lg),
          Text(
            message,
            textAlign: TextAlign.center,
            style: textTheme.titleMedium,
          ),
          if (hint != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              hint!,
              textAlign: TextAlign.center,
              style: textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

/// A coloured status badge (available / warning / etc).
class YatraStatusBadge extends StatelessWidget {
  final String label;
  final Color color;

  const YatraStatusBadge({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

/// A visual-only step indicator for the trip-planning wizard
/// (e.g. `01 ━ 02 ━ 03 ━ 04`).
///
/// This does NOT navigate; it only reflects the current [currentStep].
class YatraStepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const YatraStepIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var step = 1; step <= totalSteps; step++) ...[
          if (step > 1)
            Expanded(
              child: Container(
                height: 2,
                margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                color: step <= currentStep
                    ? scheme.primary
                    : scheme.outlineVariant,
              ),
            ),
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: step <= currentStep ? scheme.primary : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(
                color: step <= currentStep ? scheme.primary : scheme.outline,
                width: 1.5,
              ),
            ),
            child: Text(
              step.toString().padLeft(2, '0'),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: step <= currentStep ? Colors.white : scheme.outline,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Shared wizard page header: a visual step indicator plus a clear question
/// with a short helpful subtitle. Used across the setup screens so they read
/// as one guided flow.
class YatraWizardHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final int step;
  final int totalSteps;

  const YatraWizardHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.step,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        YatraStepIndicator(currentStep: step, totalSteps: totalSteps),
        const SizedBox(height: AppSpacing.xxl),
        Text(title, style: textTheme.headlineMedium),
        const SizedBox(height: AppSpacing.sm),
        Text(subtitle, style: textTheme.bodyLarge),
      ],
    );
  }
}
