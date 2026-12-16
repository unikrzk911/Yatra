import '../l10n/l10n.dart';

enum Season { spring, monsoon, autumn, winter }

enum Suitability { high, suitable, moderate, less }

class SeasonResult {
  final Season season;
  final Suitability suitability;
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
    return _analyzeDestination(
      destination: destination,
      season: seasonOfMonth(departureDate.month),
    );
  }

  static Season seasonOfMonth(int month) => switch (month) {
    >= 3 && <= 5 => Season.spring,
    >= 6 && <= 8 => Season.monsoon,
    >= 9 && <= 11 => Season.autumn,
    _ => Season.winter,
  };

  static SeasonResult _analyzeDestination({
    required String destination,
    required Season season,
  }) {
    final l10n = appL10n;
    final label = l10n.season(season);
    final favorable = season == Season.autumn || season == Season.spring;

    SeasonResult result(Suitability suitability, String message) =>
        SeasonResult(
          season: season,
          suitability: suitability,
          message: message,
        );

    switch (destination) {
      case 'Mustang':
        if (season == Season.monsoon) {
          return result(Suitability.less, l10n.seasonMsgMustangMonsoon);
        }

        if (favorable) {
          return result(Suitability.high, l10n.seasonMsgMustangGood(label));
        }

        return result(Suitability.moderate, l10n.seasonMsgMustangWinter);

      case 'Pokhara':
        if (season == Season.monsoon) {
          return result(Suitability.moderate, l10n.seasonMsgPokharaMonsoon);
        }

        return result(Suitability.suitable, l10n.seasonMsgPokharaOk(label));

      case 'Chitwan':
        if (season == Season.monsoon) {
          return result(Suitability.moderate, l10n.seasonMsgChitwanMonsoon);
        }

        return result(Suitability.suitable, l10n.seasonMsgChitwanOk(label));

      case 'Everest':
      case 'Annapurna':
        if (season == Season.monsoon) {
          return result(Suitability.less, l10n.seasonMsgTrekMonsoon);
        }

        if (favorable) {
          return result(Suitability.high, l10n.seasonMsgTrekGood(label));
        }

        return result(Suitability.moderate, l10n.seasonMsgTrekCold(label));

      case 'Kathmandu':
      default:
        return result(Suitability.suitable, l10n.seasonMsgKathmandu(label));
    }
  }
}
