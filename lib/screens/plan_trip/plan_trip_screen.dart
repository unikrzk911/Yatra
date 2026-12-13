import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import '../travel_dates/travel_dates_screen.dart';

class PlanTripScreen extends StatelessWidget {
  const PlanTripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.commonPlanYourTrip)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),

              Text(context.l10n.planTripTitle, style: textTheme.headlineMedium),

              const SizedBox(height: 12),

              Text(context.l10n.planTripSubtitle, style: textTheme.bodyLarge),

              const SizedBox(height: 40),

              InfoBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.travel_explore, size: 42, color: scheme.primary),
                    const SizedBox(height: 16),
                    Text(
                      context.l10n.planTripCardTitle,
                      style: textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      context.l10n.planTripCardBody,
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),

              const Spacer(),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TravelDatesScreen(),
                    ),
                  );
                },
                child: Text(context.l10n.commonStartPlanning),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
