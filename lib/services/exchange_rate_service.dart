import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import 'trip_cost_estimator.dart';

/// Refreshes [TripCostEstimator]'s exchange rates from a free, keyless API.
///
/// Rates are display/estimate only. When the network is unavailable the
/// estimator keeps its built-in fallback rates, so nothing ever blocks on this.
class ExchangeRateService {
  ExchangeRateService._();

  static final Uri _endpoint = Uri.parse(
    'https://open.er-api.com/v6/latest/NPR',
  );

  /// Fetches today's rates and applies them. Never throws.
  static Future<void> refresh() async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);

    try {
      final request = await client.getUrl(_endpoint);
      final response = await request.close().timeout(
        const Duration(seconds: 10),
      );

      if (response.statusCode != 200) return;

      final body = await response.transform(utf8.decoder).join();
      final rates = nprRatesFromApi(jsonDecode(body));

      if (rates.isNotEmpty) TripCostEstimator.updateRates(rates);
    } catch (e) {
      debugPrint('Exchange rate refresh failed, using fallback rates: $e');
    } finally {
      client.close(force: true);
    }
  }

  /// Converts the API's "1 NPR = x CUR" response into "1 CUR = y NPR".
  ///
  /// Only currencies the app offers are returned, and only sane positive
  /// values, so a malformed response cannot zero out a price.
  @visibleForTesting
  static Map<String, double> nprRatesFromApi(Object? json) {
    if (json is! Map ||
        json['result'] != 'success' ||
        json['base_code'] != 'NPR') {
      return const {};
    }

    final raw = json['rates'];
    if (raw is! Map) return const {};

    final result = <String, double>{};

    for (final currency in TripCostEstimator.supportedCurrencies) {
      final perNpr = raw[currency];
      if (perNpr is num && perNpr > 0) {
        result[currency] = 1 / perNpr.toDouble();
      }
    }

    return result;
  }
}
