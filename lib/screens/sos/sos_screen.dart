import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/l10n.dart';
import '../../models/user_profile.dart';
import '../../services/firestore_service.dart';
import '../../services/location_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/yatra_components.dart';

/// How an SOS share request is resolved.
typedef LocationProvider = Future<Position?> Function();
typedef PermissionCheck = Future<bool> Function();
typedef ProfileProvider = Future<UserProfile?> Function();

/// Fetches the user's position for the SOS flow.
Future<Position?> _defaultLocationProvider() =>
    LocationService.getCurrentLocation();

/// Whether location access is allowed for the SOS flow.
Future<bool> _defaultPermissionCheck() =>
    LocationService.isLocationAccessAllowed();

/// Fetches the authenticated user's saved Firestore profile.
Future<UserProfile?> _defaultProfileProvider() =>
    FirestoreService().getCurrentUserProfile();

/// Builds the shareable SOS message. Kept as a pure function so widget tests
/// can assert on it without any platform plugins.
String buildSosMessage({
  required String name,
  required String phone,
  required String emergencyContactName,
  required String emergencyContactPhone,
  required double? latitude,
  required double? longitude,
  required String destination,
}) {
  final location = latitude == null || longitude == null
      ? 'current location could not be pinned. Sharing approximate area only.'
      : 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';

  return [
    'URGENT — SOS HELP REQUEST from $name.',
    'Phone: $phone',
    if (emergencyContactName.isNotEmpty)
      'Emergency contact: $emergencyContactName ($emergencyContactPhone)',
    'My destination: $destination',
    'My location: $location',
  ].join('\n');
}

/// Nepal emergency numbers shown on the SOS screen, in display order.
const kNepalEmergencyNumbers = <({String label, String number})>[
  (label: 'Police', number: '100'),
  (label: 'Fire', number: '101'),
  (label: 'Ambulance', number: '102'),
  (label: 'Tourist Police', number: '1144'),
];

/// The dialer URI for [number]. Opens the phone app with the number filled in;
/// the user still presses call, so no CALL_PHONE permission is needed.
Uri emergencyDialUri(String number) =>
    Uri(scheme: 'tel', path: number.replaceAll(RegExp(r'[^0-9+]'), ''));

/// SOS screen. Location is read on-device, profile details are loaded from
/// Firestore, and the user explicitly shares the prepared message. Nothing is
/// sent automatically.
class SosScreen extends StatefulWidget {
  final LocationProvider? locationProvider;
  final PermissionCheck? permissionCheck;
  final ProfileProvider? profileProvider;

  const SosScreen({
    super.key,
    this.locationProvider,
    this.permissionCheck,
    this.profileProvider,
  });

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  bool _loading = true;
  bool _allowed = false;
  Position? _position;
  String? _error;

  UserProfile? _profile;
  bool _profileLoading = true;
  String? _profileError;

  @override
  void initState() {
    super.initState();
    _locate();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final provider = widget.profileProvider ?? _defaultProfileProvider;

    try {
      final profile = await provider();
      if (!mounted) return;

      setState(() {
        _profile = profile;
        _profileLoading = false;
        _profileError = null;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _profile = null;
        _profileLoading = false;
        _profileError = context.l10n.sosProfileLoadFailed;
      });
    }
  }

  Future<void> _locate() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    final check = widget.permissionCheck ?? _defaultPermissionCheck;
    final provider = widget.locationProvider ?? _defaultLocationProvider;

    try {
      final allowed = await check();
      if (!mounted) return;

      if (!allowed) {
        setState(() {
          _loading = false;
          _allowed = false;
        });
        return;
      }

      final position = await provider();
      if (!mounted) return;

      setState(() {
        _loading = false;
        _allowed = true;
        _position = position;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = context.l10n.sosLocationFailed;
      });
    }
  }

  Future<void> _shareSos() async {
    final profile = _profile;
    final name = profile?.name.trim() ?? '';
    final phone = profile?.phone?.trim() ?? '';
    final emergencyContactName = profile?.emergencyContactName?.trim() ?? '';
    final emergencyContactPhone = profile?.emergencyContactPhone?.trim() ?? '';

    final message = buildSosMessage(
      name: name.isEmpty ? 'Yatra traveler' : name,
      phone: phone.isEmpty ? '-' : phone,
      emergencyContactName: emergencyContactName,
      emergencyContactPhone: emergencyContactPhone,
      latitude: _position?.latitude,
      longitude: _position?.longitude,
      destination: _profileDestination(),
    );

    await SharePlus.instance.share(ShareParams(text: message));
  }

  String _profileDestination() {
    return 'My planned trip in Nepal';
  }

  void _openSettings() {
    Geolocator.openAppSettings();
  }

  void _openGoogleMaps() {
    final position = _position;
    if (position == null) return;
    launchUrl(
      Uri.parse(
        'https://www.google.com/maps/search/?api=1&query='
        '${position.latitude},${position.longitude}',
      ),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.sosTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              YatraCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, color: AppColors.primary),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        context.l10n.sosIntro,
                        style: AppType.bodyEmphasis,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              YatraSectionTitle(title: context.l10n.sosEmergencyNumbers),
              const SizedBox(height: AppSpacing.md),
              YatraCard(
                child: Column(
                  children: [
                    for (final entry in kNepalEmergencyNumbers)
                      _numberRow(entry.label, entry.number),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              YatraSectionTitle(title: context.l10n.commonEmergencyContact),
              const SizedBox(height: AppSpacing.md),
              YatraCard(child: _buildEmergencyContactCard()),

              const SizedBox(height: AppSpacing.xl),

              YatraSectionTitle(title: context.l10n.sosCurrentLocation),
              const SizedBox(height: AppSpacing.md),
              YatraCard(child: _buildLocationCard()),

              const SizedBox(height: AppSpacing.xl),

              if (_loading)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                )
              else if (!_allowed)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _error ?? context.l10n.sosLocationNotAllowed,
                      style: AppType.bodyEmphasis,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    YatraSecondaryButton(
                      label: context.l10n.sosOpenSettings,
                      icon: Icons.settings,
                      onPressed: _openSettings,
                    ),
                  ],
                )
              else if (_error != null)
                Text(_error!, style: AppType.bodyEmphasis)
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    YatraPrimaryButton(
                      label: context.l10n.sosShare,
                      icon: Icons.emergency_share,
                      onPressed: _shareSos,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    YatraSecondaryButton(
                      label: context.l10n.sosOpenMaps,
                      icon: Icons.map_outlined,
                      onPressed: _openGoogleMaps,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmergencyContactCard() {
    if (_profileLoading) {
      return Row(
        children: [
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          SizedBox(width: AppSpacing.md),
          Text(context.l10n.sosLoadingContact),
        ],
      );
    }

    if (_profileError != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_profileError!, style: AppType.caption),
          const SizedBox(height: AppSpacing.xs),
          Text(context.l10n.sosContactInProfile, style: AppType.caption),
        ],
      );
    }

    final contactName = _profile?.emergencyContactName?.trim() ?? '';
    final contactPhone = _profile?.emergencyContactPhone?.trim() ?? '';
    if (contactName.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.sosNoContact, style: AppType.bodyEmphasis),
          const SizedBox(height: AppSpacing.xs),
          Text(context.l10n.sosNoContactHint, style: AppType.caption),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(contactName, style: AppType.bodyEmphasis),
                  const SizedBox(height: AppSpacing.xs),
                  Text(contactPhone, style: AppType.caption),
                ],
              ),
            ),
            if (contactPhone.isNotEmpty)
              IconButton(
                onPressed: () => _call(contactPhone),
                icon: Icon(Icons.call, color: AppColors.primary),
                tooltip: context.l10n.sosCall(contactName),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildLocationCard() {
    if (_loading) {
      return Row(
        children: [
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          SizedBox(width: AppSpacing.md),
          Text(context.l10n.sosLocating),
        ],
      );
    }

    if (!_allowed) {
      return Row(
        children: [
          Icon(Icons.location_off, color: AppColors.danger),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(_error ?? context.l10n.sosNoLocationAccess)),
        ],
      );
    }

    final position = _position;
    if (position == null) {
      return Row(
        children: [
          Icon(Icons.location_disabled, color: AppColors.warning),
          SizedBox(width: AppSpacing.md),
          Expanded(child: Text(context.l10n.sosLocationApprox)),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.my_location, color: AppColors.success),
            const SizedBox(width: AppSpacing.md),
            Text(
              '${position.latitude.toStringAsFixed(5)}, '
              '${position.longitude.toStringAsFixed(5)}',
              style: AppType.bodyEmphasis,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(context.l10n.sosLocated, style: AppType.caption),
      ],
    );
  }

  Widget _numberRow(String label, String number) {
    return InkWell(
      onTap: () => _call(number),
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          children: [
            Expanded(child: Text(_emergencyLabel(label))),
            Text(number, style: AppType.label),
            const SizedBox(width: AppSpacing.md),
            Icon(
              Icons.call,
              color: AppColors.primary,
              semanticLabel: context.l10n.sosCall(_emergencyLabel(label)),
            ),
          ],
        ),
      ),
    );
  }

  /// Translated name for an entry of [kNepalEmergencyNumbers].
  String _emergencyLabel(String label) {
    final l10n = context.l10n;
    return switch (label) {
      'Police' => l10n.sosPolice,
      'Fire' => l10n.sosFire,
      'Ambulance' => l10n.sosAmbulance,
      'Tourist Police' => l10n.sosTouristPolice,
      _ => label,
    };
  }

  /// Opens the dialer with [number] filled in.
  Future<void> _call(String number) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final opened = await launchUrl(emergencyDialUri(number));

    if (!opened) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.sosDialFailed(number))),
      );
    }
  }
}
