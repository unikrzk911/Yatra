import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/itinerary_booking.dart';
import '../../models/travel_route_model.dart';
import '../../services/preview_mode.dart';
import '../../services/booking_repository.dart';
import '../../services/firestore_booking_service.dart';
import '../../services/recommendation_service.dart';
import '../../services/trip_cost_estimator.dart';
import '../../theme/app_theme.dart';
import '../../widgets/yatra_components.dart';
import 'booking_details_screen.dart';

/// Shown when the booking could not be written to the backend.
///
/// The raw backend exception is never surfaced to the tourist.
String kBookingSubmitFailureMessage(BuildContext context) =>
    context.l10n.reviewSubmitFailed;

/// Review step shown before an itinerary booking request is submitted.
///
/// Protects the user from accidental submissions: everything already known
/// about the trip (destination, dates, route, travelers, estimate) is shown,
/// and the single action — "Submit Booking Request" — persists a Pending
/// booking in Firestore. NO payment happens here.
class BookingReviewScreen extends StatefulWidget {
  final String touristType;
  final String destination;
  final DateTime startDate;
  final DateTime endDate;
  final String currency;
  final TripCostEstimate estimate;
  final int duration;
  final String travelType;
  final int adultCount;
  final int childCount;
  final int groupSize;
  final String? packageTitle;
  final TravelRoute route;
  final List<DayPlan> dayPlans;

  /// Booking persistence backend.
  ///
  /// Defaults to [FirestoreBookingService]. Tests inject a fake so no widget
  /// test ever touches Firestore.
  final BookingRepository? repository;

  const BookingReviewScreen({
    super.key,
    required this.touristType,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.currency,
    required this.estimate,
    required this.duration,
    required this.travelType,
    required this.adultCount,
    required this.childCount,
    required this.groupSize,
    this.packageTitle,
    required this.route,
    required this.dayPlans,
    this.repository,
  });

  @override
  State<BookingReviewScreen> createState() => _BookingReviewScreenState();
}

class _BookingReviewScreenState extends State<BookingReviewScreen> {
  /// True while the Firestore write is in flight.
  ///
  /// Guards the submit action so repeated taps can never create two booking
  /// documents.
  bool _submitting = false;

  /// Resolved lazily so an injected repository is never bypassed.
  late final BookingRepository _repository =
      widget.repository ?? FirestoreBookingService();

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _currency(double nprAmount) {
    return TripCostEstimator.formatInCurrency(nprAmount, widget.currency);
  }

  Future<void> _submit() async {
    // Synchronous guard: the flag is set before the first await, so a second
    // tap in the same frame cannot start a second write.
    if (_submitting) return;

    // An admin previewing the tourist app must not create a real booking
    // request. The preview flag is a local one, so this is the only thing
    // standing between a preview and a live write.
    if (PreviewModeScope.guard(context)) return;

    setState(() => _submitting = true);

    ItineraryBooking? created;

    try {
      // The trip snapshots supplied to this screen are persisted verbatim.
      // Pricing, routing and itinerary are never recomputed here.
      created = await _repository.createBooking(
        destination: widget.destination,
        startDate: widget.startDate,
        endDate: widget.endDate,
        touristType: widget.touristType,
        adultCount: widget.adultCount,
        childCount: widget.childCount,
        travelType: widget.travelType,
        groupSize: widget.groupSize,
        currency: widget.currency,
        estimatedCost: widget.estimate.total,
        duration: widget.duration,
        packageTitle: widget.packageTitle,
        route: widget.route,
        dayPlans: widget.dayPlans,
      );
    } catch (_) {
      // Firestore is the source of truth: no silent local fallback.
      created = null;
    }

    if (!mounted) return;

    setState(() => _submitting = false);

    if (created == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(kBookingSubmitFailureMessage(context))),
      );

      return;
    }

    await _showConfirmation(created);
  }

  Future<void> _showConfirmation(ItineraryBooking booking) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(context.l10n.reviewSubmitted),
          content: Text(
            context.l10n.reviewSubmittedBody(
              context.l10n.bookingStatus(BookingStatus.pending),
            ),
          ),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                // booking.id is the Firestore document ID used for lookups.
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookingDetailsScreen(
                      bookingId: booking.id,
                      repository: _repository,
                    ),
                  ),
                );
              },
              child: Text(context.l10n.reviewViewBooking),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.reviewTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.reviewSubtitle, style: textTheme.bodyLarge),

              const SizedBox(height: AppSpacing.xl),

              YatraSectionTitle(title: context.l10n.bookingTripSummary),
              const SizedBox(height: AppSpacing.md),
              YatraCard(
                child: Column(
                  children: [
                    YatraInfoRow(
                      label: context.l10n.commonDestination,
                      value: widget.destination,
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonTripDates,
                      value:
                          '${_formatDate(widget.startDate)} – '
                          '${_formatDate(widget.endDate)}',
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonTripType,
                      value: widget.route.isRoundTrip
                          ? context.l10n.boardRoundTrip
                          : context.l10n.boardOneWay,
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonDuration,
                      value: context.l10n.commonDays(widget.duration),
                    ),
                    YatraInfoRow(
                      label: context.l10n.reviewTravelerCount,
                      value: '${widget.groupSize}',
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonAdults,
                      value: '${widget.adultCount}',
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonChildren,
                      value: '${widget.childCount}',
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonTouristType,
                      value: context.l10n.touristType(widget.touristType),
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonTravelType,
                      value: context.l10n.travelType(widget.travelType),
                    ),
                    if (widget.packageTitle != null)
                      YatraInfoRow(
                        label: context.l10n.commonPackage,
                        value: widget.packageTitle!,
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
                      widget.route.routeDescription,
                    ),
                    if (widget.route.isRoundTrip &&
                        widget.route.returnSegments.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.sm),
                      _routeLine(
                        context.l10n.commonComingBack,
                        _returnRouteDescription(),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              YatraSectionTitle(title: context.l10n.commonEstimatedCost),
              const SizedBox(height: AppSpacing.sm),
              Text(context.l10n.reviewEstimateNote, style: textTheme.bodySmall),
              const SizedBox(height: AppSpacing.md),
              YatraCard(
                child: Column(
                  children: [
                    YatraInfoRow(
                      label: context.l10n.commonTransport,
                      value: _currency(widget.estimate.transport),
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonStay,
                      value: _currency(widget.estimate.stay),
                    ),
                    YatraInfoRow(
                      label: context.l10n.commonActivities,
                      value: _currency(widget.estimate.activity),
                    ),
                    if (widget.estimate.packagePrice > 0)
                      YatraInfoRow(
                        label: context.l10n.commonPackage,
                        value: _currency(widget.estimate.packagePrice),
                      ),
                    const Divider(height: AppSpacing.xl),
                    YatraInfoRow(
                      label: context.l10n.commonEstimatedCost,
                      value: _currency(widget.estimate.total),
                      emphasized: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              YatraSectionTitle(title: context.l10n.reviewSelectedItinerary),
              const SizedBox(height: AppSpacing.md),
              YatraCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final day in widget.dayPlans)
                      Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: Text(
                          context.l10n.bookingDaySummary(
                            day.day,
                            _daySummary(day),
                          ),
                          style: textTheme.bodyMedium,
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),

              YatraPrimaryButton(
                label: context.l10n.reviewSubmit,
                icon: Icons.event_available_outlined,
                loading: _submitting,
                onPressed: _submit,
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ),
        ),
      ),
    );
  }

  String _returnRouteDescription() {
    final points = <String>[
      widget.route.returnSegments.first.from,
      ...widget.route.returnSegments.map((s) => s.to),
    ];

    return points.join(' → ');
  }

  String _daySummary(DayPlan day) {
    if (day.items.isEmpty) return context.l10n.commonRestDay;

    return day.items.map((item) => item.title).take(2).join(' • ');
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
