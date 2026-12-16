import '../l10n/l10n.dart';

class SeasonResult {
  final String season;
  final String suitability;
  final String message;

  const SeasonResult({
    required this.season,
    required this.suitability,
    required this.message,
  });
}

class SeasonService {
  static SeasonResult analyze({
    required String destination,
    required DateTime departureDate,
  }) {
    final month = departureDate.month;

    String season;

    if (month >= 3 && month <= 5) {
      season = 'Spring';
    } else if (month >= 6 && month <= 8) {
      season = 'Monsoon';
    } else if (month >= 9 && month <= 11) {
      season = 'Autumn';
    } else {
      season = 'Winter';
    }

    return _analyzeDestination(destination: destination, season: season);
  }

  static SeasonResult _analyzeDestination({
    required String destination,
    required String season,
  }) {
    final l10n = appL10n;
    final label = l10n.season(season);

    switch (destination) {
      case 'Mustang':
        if (season == 'Monsoon') {
          return SeasonResult(
            season: 'Monsoon',
            suitability: 'Less Suitable',
            message:
                l10n.seasonMsgMustangMonsoon,
          );
        }

        if (season == 'Autumn' || season == 'Spring') {
          return SeasonResult(
            season: season,
            suitability: 'Highly Suitable',
            message:
                l10n.seasonMsgMustangGood(label),
          );
        }

        return SeasonResult(
          season: season,
          suitability: 'Moderately Suitable',
          message:
              l10n.seasonMsgMustangWinter,
        );

      case 'Pokhara':
        if (season == 'Monsoon') {
          return SeasonResult(
            season: 'Monsoon',
            suitability: 'Moderately Suitable',
            message:
                l10n.seasonMsgPokharaMonsoon,
          );
        }

        return SeasonResult(
          season: season,
          suitability: 'Suitable',
          message:
              l10n.seasonMsgPokharaOk(label),
        );

      case 'Chitwan':
        if (season == 'Monsoon') {
          return SeasonResult(
            season: 'Monsoon',
            suitability: 'Moderately Suitable',
            message:
                l10n.seasonMsgChitwanMonsoon,
          );
        }

        return SeasonResult(
          season: season,
          suitability: 'Suitable',
          message: l10n.seasonMsgChitwanOk(label),
        );

      case 'Everest':
      case 'Annapurna':
        if (season == 'Monsoon') {
          return SeasonResult(
            season: 'Monsoon',
            suitability: 'Less Suitable',
            message:
                l10n.seasonMsgTrekMonsoon,
          );
        }

        if (season == 'Autumn' || season == 'Spring') {
          return SeasonResult(
            season: season,
            suitability: 'Highly Suitable',
            message:
                l10n.seasonMsgTrekGood(label),
          );
        }

        return SeasonResult(
          season: season,
          suitability: 'Moderately Suitable',
          message:
              l10n.seasonMsgTrekCold(label),
        );

      case 'Kathmandu':
      default:
        return SeasonResult(
          season: season,
          suitability: 'Suitable',
          message:
              l10n.seasonMsgKathmandu(label),
        );
    }
  }
}
