import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../navigation/app_entry_navigation.dart';
import '../../services/app_entry.dart';
import '../../services/firestore_service.dart';
import '../../services/profile_session.dart';
import '../../widgets/yatra_components.dart';

class TouristTypeSetupScreen extends StatefulWidget {
  const TouristTypeSetupScreen({super.key});

  @override
  State<TouristTypeSetupScreen> createState() => _TouristTypeSetupScreenState();
}

class _TouristTypeSetupScreenState extends State<TouristTypeSetupScreen> {
  /// Resolved lazily so a widget test that only checks the routing never
  /// constructs a Firestore client.
  late final FirestoreService _firestore = FirestoreService();

  String? _selectedTouristType;
  bool _saving = false;

  Future<void> _continue() async {
    if (_selectedTouristType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.touristSetupSelectPrompt)),
      );
      return;
    }

    setState(() {
      _saving = true;
    });

    try {
      await _firestore.updateUserProfile({'touristType': _selectedTouristType});

      if (!mounted) return;

      // The profile is re-read rather than assumed. Onboarding can also be
      // reached by an admin who lacks a tourist type, and that admin belongs
      // in the admin app, not on the tourist home screen.
      final entry = await AppEntryResolver(
        profileLoader: _firestore.getCurrentUserProfile,
      ).resolveCurrentEntry(session: _session);

      if (!mounted) return;

      unawaited(AppEntryNavigation.goToAppEntry(context, entry));
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.touristSetupSaveFailed(e.toString())),
        ),
      );

      setState(() {
        _saving = false;
      });
    }
  }

  /// The app-wide profile session, or null in an isolated widget test.
  ProfileSession? get _session => ProfileSessionScope.maybeOf(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.touristSetupTitle),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              Text(
                context.l10n.touristTypeQuestion,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                context.l10n.touristTypeHelp,
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 32),

              _buildOption(
                value: 'Domestic Tourist',
                title: context.l10n.touristTypeDomestic,
                subtitle: context.l10n.touristTypeDomesticHint,
              ),

              const SizedBox(height: 16),

              _buildOption(
                value: 'International Tourist',
                title: context.l10n.touristTypeInternational,
                subtitle: context.l10n.touristTypeInternationalHint,
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: YatraPrimaryButton(
                  label: _saving ? 'Saving...' : context.l10n.commonContinue,
                  onPressed: _saving ? null : _continue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// [value] is what is stored on the profile; [title] is the translated label.
  Widget _buildOption({
    required String value,
    required String title,
    required String subtitle,
  }) {
    final isSelected = _selectedTouristType == value;

    return InkWell(
      onTap: _saving
          ? null
          : () {
              setState(() {
                _selectedTouristType = value;
              });
            },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(subtitle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
