import 'package:flutter/widgets.dart';

import '../models/package_model.dart';
import '../models/place_model.dart';
import '../models/route_config.dart';
import 'package_repository.dart';
import 'place_repository.dart';
import 'route_repository.dart';

/// Where a catalog load currently stands.
enum CatalogStatus {
  idle,
  loading,
  ready,
  error,
}

/// Shared read model for the places, packages and routes available
/// to the tourist application.
///
/// Each catalog loads independently:
/// - Places come from [PlaceRepository].
/// - Packages come from [PackageRepository].
/// - Routes come from [RouteRepository].
///
/// A failure in one catalog does not prevent the other catalogs from loading.
/// Previously loaded data is retained if a refresh fails.
class TouristCatalogController extends ChangeNotifier {
  TouristCatalogController({
    PlaceRepository? placeRepository,
    PackageRepository? packageRepository,
    RouteRepository? routeRepository,
  }) : _places = placeRepository,
       _packages = packageRepository,
       _routes = routeRepository;

  final PlaceRepository? _places;
  final PackageRepository? _packages;
  final RouteRepository? _routes;

  // ------------------------------------------------------------
  // PLACE AND PACKAGE CATALOG STATE
  // ------------------------------------------------------------

  CatalogStatus _status = CatalogStatus.idle;
  CatalogStatus _refreshStatus = CatalogStatus.idle;

  List<Place> _placeCatalog = const <Place>[];
  List<TourPackage> _packageCatalog = const <TourPackage>[];

  String? _errorMessage;

  // ------------------------------------------------------------
  // ROUTE CATALOG STATE
  // ------------------------------------------------------------

  CatalogStatus _routeStatus = CatalogStatus.idle;

  List<RouteConfig> _routeCatalog = const <RouteConfig>[];

  String? _routeErrorMessage;

  /// Keeps track of an active route-loading operation.
  ///
  /// Multiple callers share the same operation instead of sending
  /// duplicate route requests.
  Future<void>? _routeLoadInProgress;

  // ------------------------------------------------------------
  // PLACE AND PACKAGE GETTERS
  // ------------------------------------------------------------

  /// Current loading state of places and packages.
  CatalogStatus get status => _status;

  /// Status of a background refresh of places and packages.
  CatalogStatus get refreshStatus => _refreshStatus;

  /// Active places currently available to the tourist application.
  List<Place> get places => _placeCatalog;

  /// Active packages currently available to the tourist application.
  List<TourPackage> get packages => _packageCatalog;

  /// Regions that have at least one active package.
  ///
  /// The list is generated from the loaded package catalog.
  List<String> get regions {
    final seen = <String>{};

    for (final package in _packageCatalog) {
      seen.add(package.region);
    }

    final result = seen.toList()..sort();

    return result;
  }

  /// Whether the places and packages catalog has completed loading.
  bool get isReady => _status == CatalogStatus.ready;

  /// Whether the initial places and packages load is in progress.
  bool get isLoading =>
      _status == CatalogStatus.loading &&
      _placeCatalog.isEmpty;

  /// Whether the loaded places and packages catalogs are both empty.
  bool get isEmpty =>
      _status == CatalogStatus.ready &&
      _placeCatalog.isEmpty &&
      _packageCatalog.isEmpty;

  /// Error message for the places and packages catalog.
  String? get errorMessage => _errorMessage;

  /// Whether places and packages are currently being refreshed.
  bool get isRefreshing =>
      _refreshStatus == CatalogStatus.loading;

  // ------------------------------------------------------------
  // ROUTE GETTERS
  // ------------------------------------------------------------

  /// Active route configurations loaded from the route repository.
  List<RouteConfig> get routes => _routeCatalog;

  /// Current loading state of the route catalog.
  CatalogStatus get routeStatus => _routeStatus;

  /// Error message for the route catalog, if one exists.
  String? get routeErrorMessage => _routeErrorMessage;

  /// Whether the route catalog is currently loading.
  bool get isRouteLoading =>
      _routeStatus == CatalogStatus.loading;

  /// Whether at least one route configuration is available.
  bool get hasRouteData => _routeCatalog.isNotEmpty;

  // ------------------------------------------------------------
  // ROUTE LOADING
  // ------------------------------------------------------------

  /// Loads active route configurations independently.
  ///
  /// If another route-loading operation is already running,
  /// the caller waits for that same operation.
  ///
  /// If the route repository is unavailable or loading fails,
  /// routeStatus becomes [CatalogStatus.error].
  ///
  /// Previously loaded routes are retained after a failed refresh.
  Future<void> _loadRoutes({bool force = false}) {
    // Reuse an operation that is already in progress.
    final inProgress = _routeLoadInProgress;

    if (inProgress != null) {
      return inProgress;
    }

    // Do not reload an already-loaded catalog unless forced.
    if (_routeStatus == CatalogStatus.ready && !force) {
      return Future<void>.value();
    }

    // Schedule the operation so the in-progress reference is assigned
    // before the loading operation starts notifying listeners.
    final operation = Future<void>.microtask(_performRouteLoad);

    _routeLoadInProgress = operation;

    return operation.whenComplete(() {
      if (identical(_routeLoadInProgress, operation)) {
        _routeLoadInProgress = null;
      }
    });
  }

  /// Performs the actual route repository request.
  Future<void> _performRouteLoad() async {
    _routeStatus = CatalogStatus.loading;
    _routeErrorMessage = null;

    notifyListeners();

    try {
      final repository = _routes;

      if (repository == null) {
        throw StateError('Route repository is unavailable.');
      }

      // getAllRoutes() returns active routes by default.
      final loadedRoutes = await repository.getAllRoutes();

      _routeCatalog = List<RouteConfig>.unmodifiable(loadedRoutes);

      _routeStatus = CatalogStatus.ready;
      _routeErrorMessage = null;
    } catch (_) {
      // Do not erase previously loaded routes when a refresh fails.
      _routeStatus = CatalogStatus.error;

      if (_routeCatalog.isEmpty) {
        _routeErrorMessage =
            'Live route information is unavailable. '
            'Showing built-in route references.';
      } else {
        _routeErrorMessage =
            'Unable to refresh live routes. '
            'Showing the last loaded route data.';
      }
    }

    notifyListeners();
  }

  /// Explicitly reloads only the route catalog.
  Future<void> refreshRoutes() {
    return _loadRoutes(force: true);
  }

  // ------------------------------------------------------------
  // PLACE AND PACKAGE LOADING
  // ------------------------------------------------------------

  /// Loads places, packages and routes.
  ///
  /// Each catalog loads independently. A route-loading failure does not
  /// prevent places and packages from loading.
  ///
  /// Set [force] to true to request fresh data even when a catalog
  /// has already loaded successfully.
  Future<void> load({bool force = false}) async {
    // Start route loading independently.
    final routeLoad = _loadRoutes(force: force);

    // Reuse the already-loaded places and packages when possible.
    if (_status == CatalogStatus.ready && !force) {
      await routeLoad;
      return;
    }

    // Do not start another places/packages request while one is running.
    if (_status == CatalogStatus.loading) {
      await routeLoad;
      return;
    }

    // A refresh over existing data keeps the current lists visible.
    final bool isRefresh = _status == CatalogStatus.ready;

    if (isRefresh) {
      _refreshStatus = CatalogStatus.loading;
    } else {
      _status = CatalogStatus.loading;
    }

    _errorMessage = null;

    notifyListeners();

    try {
      final loadedPlaces = _places == null
          ? const <Place>[]
          : await _places.getAllPlaces();

      final loadedPackages = _packages == null
          ? const <TourPackage>[]
          : await _packages.getAllPackages();

      _placeCatalog = List<Place>.unmodifiable(loadedPlaces);
      _packageCatalog = List<TourPackage>.unmodifiable(loadedPackages);

      _status = CatalogStatus.ready;
      _refreshStatus = CatalogStatus.idle;
      _errorMessage = null;
    } catch (_) {
      // Preserve previously loaded data if the request fails.
      _status =
          _placeCatalog.isEmpty && _packageCatalog.isEmpty
              ? CatalogStatus.error
              : CatalogStatus.ready;

      _refreshStatus = CatalogStatus.idle;

      _errorMessage =
          'Unable to load travel information. Please try again.';
    }

    notifyListeners();

    // Complete the overall load after the independent route request.
    await routeLoad;
  }

  /// Explicitly reloads places, packages and routes.
  Future<void> refresh() {
    return load(force: true);
  }

  // ------------------------------------------------------------
  // PLACE LOOKUP
  // ------------------------------------------------------------

  /// Finds a place by name, ignoring case and surrounding whitespace.
  ///
  /// Returns null when the place is not in the active catalog.
  Place? findPlaceByName(String name) {
    final target = name.trim().toLowerCase();

    if (target.isEmpty) {
      return null;
    }

    for (final place in _placeCatalog) {
      if (place.name.trim().toLowerCase() == target) {
        return place;
      }
    }

    return null;
  }

  // ------------------------------------------------------------
  // PACKAGE LOOKUP
  // ------------------------------------------------------------

  /// Finds a package by its ID.
  ///
  /// Returns null when the package is not in the active catalog.
  TourPackage? packageById(String id) {
    for (final package in _packageCatalog) {
      if (package.id == id) {
        return package;
      }
    }

    return null;
  }

  /// Returns active packages belonging to the specified region.
  List<TourPackage> packagesForRegion(String region) {
    return _packageCatalog
        .where((package) => package.region == region)
        .toList();
  }

  // ------------------------------------------------------------
  // CLEANUP
  // ------------------------------------------------------------

  @override
  void dispose() {
    _placeCatalog = const <Place>[];
    _packageCatalog = const <TourPackage>[];
    _routeCatalog = const <RouteConfig>[];

    super.dispose();
  }
}

// ============================================================
// TOURIST CATALOG SCOPE
// ============================================================

/// Provides one shared [TouristCatalogController] to the tourist screens.
///
/// The same controller can be accessed by Home, package screens,
/// the trip planner and recommendation screens.
class TouristCatalogScope
    extends InheritedNotifier<TouristCatalogController> {
  const TouristCatalogScope({
    super.key,
    required TouristCatalogController controller,
    required super.child,
  }) : super(notifier: controller);

  /// Gets the controller and subscribes the caller to its changes.
  ///
  /// Use inside build() or didChangeDependencies().
  static TouristCatalogController? controllerOf(
    BuildContext context,
  ) {
    return context
        .dependOnInheritedWidgetOfExactType<TouristCatalogScope>()
        ?.notifier;
  }

  /// Gets the controller without subscribing to its changes.
  ///
  /// Useful in event handlers and ordinary getters.
  static TouristCatalogController? maybeOf(
    BuildContext context,
  ) {
    return context
        .getInheritedWidgetOfExactType<TouristCatalogScope>()
        ?.notifier;
  }

  /// Gets the active places catalog, or an empty list if unavailable.
  static List<Place> placesOf(BuildContext context) {
    return maybeOf(context)?.places ?? const <Place>[];
  }

  /// Gets the active packages catalog, or an empty list if unavailable.
  static List<TourPackage> packagesOf(BuildContext context) {
    return maybeOf(context)?.packages ?? const <TourPackage>[];
  }

  /// Gets the active routes catalog, or an empty list if unavailable.
  static List<RouteConfig> routesOf(BuildContext context) {
    return maybeOf(context)?.routes ?? const <RouteConfig>[];
  }
}