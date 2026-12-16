import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/l10n.dart';
import '../../models/itinerary_booking.dart';
import '../../models/travel_coordinator.dart';
import '../../models/travel_route_model.dart';
import '../../services/booking_repository.dart';
import '../../services/preview_mode.dart';
import '../../services/profile_session.dart';
import '../../services/firestore_booking_service.dart';
import '../../services/google_maps_launcher.dart';
import '../../services/trip_cost_estimator.dart';
import '../../theme/app_theme.dart';
import '../../widgets/booking_status_chip.dart';
import '../../widgets/trip_progress.dart';
import '../../widgets/yatra_components.dart';

/// Shown when the booking document is gone or not owned by this user.
String kBookingUnavailableMessage(BuildContext context) =>
    context.l10n.bookingUnavailable;

/// Shown when the booking could not be read. The backend error is never
/// surfaced to the tourist.
String kBookingLoadFailureMessage(BuildContext context) =>
    context.l10n.bookingLoadFailed;

/// Shown when the cancellation write fails.
String kBookingCancelFailureMessage(BuildContext context) =>
    context.l10n.bookingCancelFailed;

/// Full detail view of a single itinerary booking request.
///
/// Shows everything recorded at submit time plus the coordinator section:
/// until the admin frontend assigns a coordinator, the tourist sees a
/// clear "Not assigned yet" state; afterwards the coordinator's name, phone
/// and email are shown with Call / Email actions.
class BookingDetailsScreen extends StatefulWidget {
  /// Firestore document ID of the booking to display.
  final String bookingId;

  /// Booking persistence backend.
  ///
  /// Defaults to [FirestoreBookingService]. Tests inject a fake so no widget
  /// test ever touches Firestore.
  final BookingRepository? repository;

  const BookingDetailsScreen({
    super.key,
    required this.bookingId,
    this.repository,
  });

  @override
  State<BookingDetailsScreen> createState() => _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends State<BookingDetailsScreen> {
  ItineraryBooking? _booking;
  bool _loadingBooking = true;
  String? _bookingError;

  /// True while the cancellation transaction is in flight.
  bool _cancelling = false;

  /// Guards against a stale read overwriting a newer one.
  int _loadToken = 0;

  /// Resolved lazily so an injected repository is never bypassed.
  late final BookingRepository _repository =
      widget.repository ?? FirestoreBookingService();

  @override
  void initState() {
    super.initState();
    _loadBooking();
  }

  /// Reads the booking from the backend.
  ///
  /// The widget never performs Firestore reads itself: it always goes through
  /// [BookingRepository].
  Future<void> _loadBooking({bool showLoader = true}) async {
    if (showLoader && mounted && _booking == null && !_loadingBooking) {
      setState(() {
        _loadingBooking = true;
        _bookingError = null;
      });
    }

    final token = ++_loadToken;

    try {
      final booking = await _repository.getBookingById(widget.bookingId);

      if (!mounted || token != _loadToken) return;

      setState(() {
        _booking = booking;
        _bookingError = null;
        _loadingBooking = false;
      });
    } catch (_) {
      if (!mounted || token != _loadToken) return;

      // Keep an already-rendered booking on screen when a background refresh
      // fails; only a first load switches to the full error state.
      if (_booking != null) {
        setState(() => _loadingBooking = false);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(kBookingLoadFailureMessage(context))),
        );

        return;
      }

      setState(() {
        _bookingError = kBookingLoadFailureMessage(context);
        _loadingBooking = false;
      });
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _openUrl(Uri uri) async {
    final opened = await launchUrl(uri);

    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.commonActionUnavailable)),
      );
    }
  }

  Future<void> _confirmCancel() async {
    // Cancelling is a write to a real booking, so it is blocked in preview just
    // like booking submission is.
    if (PreviewModeScope.guard(context)) return;
    final booking = _booking;

    if (booking == null) return;

    if (_cancelling) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.bookingCancelTitle),
        content: Text(context.l10n.bookingCancelBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.bookingKeep),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(context.l10n.bookingCancel),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    if (!mounted) return;

    setState(() => _cancelling = true);

    try {
      // The backend owns the status change and validates the pending state
      // transactionally. The document is never deleted.
      await _repository.cancelBooking(booking.id);
    } catch (_) {
      if (mounted) {
        setState(() => _cancelling = false);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(kBookingCancelFailureMessage(context))),
        );
      }

      return;
    }

    if (!mounted) return;

    setState(() => _cancelling = false);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.bookingCancelled)));

    // Reload so Firestore remains the source of truth for the new status.
    await _loadBooking(showLoader: false);
  }

  @override
  Widget build(BuildContext context) {
    final language = ProfileSessionScope.languageOf(context);

    if (_loadingBooking) {
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.bookingsDetailsTitle)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final booking = _booking;

    if (booking == null) {
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.bookingsDetailsTitle)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.screen),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                YatraEmptyState(
                  icon: _bookingError == null
                      ? Icons.event_busy_outlined
                      : Icons.cloud_off_outlined,
                  message: _bookingError ?? kBookingUnavailableMessage(context),
                ),
                if (_bookingError != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  YatraPrimaryButton(
                    label: context.l10n.commonTryAgain,
                    icon: Icons.refresh,
                    onPressed: () => _loadBooking(),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    final textTheme = Theme.of(context).textTheme;

    final hasReturn =
        booking.route.isRoundTrip && booking.route.returnSegments.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.bookingsDetailsTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    // The user-facing reference is the booking code; the
                    // Firestore document ID is never shown.
                    child: Text(
                      context.l10n.bookingReference(booking.bookingCode),
                      style: textTheme.titleMedium,
                    ),
                  ),
                  BookingStatusChip(status: booking.status),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),

              YatraSectionTitle(title: context.l10n.bookingTripSummary),
              const SizedBox(height: AppSpacing.md),
              YatraCard(
                child: Column(
                  children: [
                    if (booking.status == BookingStatus.pending ||
                        booking.status == BookingStatus.confirmed) ...[
                      TripProgressBar(
                        start: booking.startDate,
                        end: booking.endDate,
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    YatraInfoRow(
                      label: context.l10n.commonDestination,
                      value: booking.destination,
                    ),
                    if (booking.packageTitle != null)
                      YatraInfoRow(
                        label: context.l10n.commonPackage,
                        value: booking.packageTitle!,
                      ),
                    YatraInfoRow(
                      label: context.l10n.commonTripDates,
                      value:
                          '${_formatDate(booking.startDate)} – '
                          '${_formatDate(booking.endDate)}',
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonTripType,
                      value: booking.tripTypeLabel,
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonDuration,
                      value: context.l10n.commonDays(booking.duration),
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonTouristType,
                      value: context.l10n.touristType(booking.touristType),
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonTravelType,
                      value: context.l10n.travelType(booking.travelType),
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonTravelersLabel,
                      value: '${booking.groupSize}',
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonAdults,
                      value: '${booking.adultCount}',
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonChildren,
                      value: '${booking.childCount}',
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonEstimatedCost,
                      value: TripCostEstimator.formatInCurrency(
                        booking.estimatedCost,
                        booking.currency,
                      ),
                      emphasized: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              YatraSectionTitle(title: context.l10n.commonTripRoute),
              const SizedBox(height: AppSpacing.md),
              YatraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _routeLine(
                      context.l10n.commonGoing,
                      booking.route.routeDescription,
                    ),
                    if (hasReturn) ...[
                      const SizedBox(height: AppSpacing.sm),
                      _routeLine(
                        context.l10n.commonComingBack,
                        _returnRouteDescription(booking.route),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    _buildLegMapsButtons(context, booking),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              YatraSectionTitle(title: context.l10n.commonItinerary),
              const SizedBox(height: AppSpacing.md),
              YatraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final day in booking.dayPlans)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: Text(
                          context.l10n.bookingDaySummary(
                            day.day,
                            day.items
                                .map((item) => item.title)
                                .take(2)
                                .join(' • '),
                          ),
                          style: textTheme.bodyMedium,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              _buildCoordinatorSection(context, booking, language),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCoordinatorSection(
    BuildContext context,
    ItineraryBooking booking,
    String language,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        YatraSectionTitle(title: context.l10n.bookingsCoordinator),
        const SizedBox(height: AppSpacing.md),
        YatraCard(
          child: booking.assignedCoordinator == null
              ? _NoCoordinator(
                  language: language,
                  booking: booking,
                  onCancel: _cancelling ? null : _confirmCancel,
                )
              : _CoordinatorTile(
                  coordinator: booking.assignedCoordinator!,
                  onCall: () => _openUrl(
                    Uri(
                      scheme: 'tel',
                      path: booking.assignedCoordinator!.phone,
                    ),
                  ),
                  onEmail: () => _openUrl(
                    Uri(
                      scheme: 'mailto',
                      path: booking.assignedCoordinator!.email,
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildLegMapsButtons(BuildContext context, ItineraryBooking booking) {
    final textTheme = Theme.of(context).textTheme;
    final route = booking.route;

    if (route.isLocalExploration) {
      return Text(
        context.l10n.commonLocalExplorationNote,
        style: TextStyle(fontSize: 13, color: AppColors.onSurfaceHint),
      );
    }

    final segments = route.completeSegments;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final segment in segments)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: OutlinedButton.icon(
              onPressed: () => GoogleMapsLauncher.launch(
                context,
                from: segment.from,
                to: segment.to,
                transportation: segment.transportation,
              ),
              icon: const Icon(Icons.map_outlined, size: 18),
              label: Text(
                'View in Google Maps: ${segment.from} → ${segment.to}',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        if (booking.route.isRoundTrip &&
            booking.route.returnSegments.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            'View in Google Maps shows both your going and coming back legs.',
            style: textTheme.bodySmall,
          ),
        ],
      ],
    );
  }

  /// Describes the return legs from the stored snapshot.
  ///
  /// Return routing is never regenerated here: it is read back from the
  /// resolved `returnSegments` that Firestore persisted at booking time.
  String _returnRouteDescription(TravelRoute route) {
    final segments = route.returnSegments;

    if (segments.isEmpty) return '';

    final points = <String>[segments.first.from, ...segments.map((s) => s.to)];

    return points.join(' → ');
  }

  Widget _routeLine(String label, String value) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label: ', style: textTheme.titleMedium),
        Expanded(child: Text(value, style: textTheme.bodyMedium)),
      ],
    );
  }
}

class _NoCoordinator extends StatelessWidget {
  final String language;
  final ItineraryBooking booking;

  /// Null while the cancellation write is in flight, which disables the
  /// action so a second tap cannot start a duplicate cancellation.
  final VoidCallback? onCancel;

  const _NoCoordinator({
    required this.language,
    required this.booking,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final canCancel = booking.status == BookingStatus.pending;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.person_outline, size: 20),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                context.l10n.bookingsCoordinatorNotAssigned,
                style: AppType.bodyEmphasis,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          context.l10n.bookingsCoordinatorPending,
          style: textTheme.bodySmall,
        ),
        if (canCancel) ...[
          const SizedBox(height: AppSpacing.lg),
          YatraSecondaryButton(
            label: context.l10n.bookingCancelRequest,
            icon: Icons.close,
            onPressed: onCancel,
          ),
        ],
      ],
    );
  }
}

class _CoordinatorTile extends StatelessWidget {
  final TravelCoordinator coordinator;
  final VoidCallback onCall;
  final VoidCallback onEmail;

  const _CoordinatorTile({
    required this.coordinator,
    required this.onCall,
    required this.onEmail,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.support_agent, size: 20, color: AppColors.primary),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(coordinator.name, style: textTheme.titleMedium),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        YatraInfoRow(label: context.l10n.commonPhone, value: coordinator.phone),
        YatraInfoRow(label: context.l10n.authEmail, value: coordinator.email),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: YatraSecondaryButton(
                label: context.l10n.commonCall,
                icon: Icons.call_outlined,
                expanded: false,
                onPressed: onCall,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: YatraSecondaryButton(
                label: context.l10n.authEmail,
                icon: Icons.mail_outline,
                expanded: false,
                onPressed: onEmail,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
