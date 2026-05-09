import 'package:latlong2/latlong.dart';

enum DriverStopStatus {
  ready,
  pending,
  completed,
  rejected,
}

class DriverStop {
  final int order;
  final String farmName;
  final String location;
  final LatLng coordinates;
  final String distance;
  final String wasteType;
  final String estimatedWeight;
  final String eta;

  DriverStopStatus status;
  bool isNext;

  DriverStop({
    required this.order,
    required this.farmName,
    required this.location,
    required this.coordinates,
    required this.distance,
    required this.wasteType,
    required this.estimatedWeight,
    required this.eta,
    required this.status,
    required this.isNext,
  });
}

class DriverTripState {
  static final List<DriverStop> stops = [
    DriverStop(
      order: 1,
      farmName: 'Baraka Farm',
      location: 'Kikuyu, Kiambu County',
      coordinates: const LatLng(-1.2459, 36.6635),
      distance: '3.2 km away',
      wasteType: 'Dry Stalks',
      estimatedWeight: '1.2 tonnes',
      eta: '08:40 AM',
      status: DriverStopStatus.ready,
      isNext: true,
    ),
    DriverStop(
      order: 2,
      farmName: 'Green Valley Farm',
      location: 'Thika, Kiambu County',
      coordinates: const LatLng(-1.0333, 37.0693),
      distance: '18.5 km away',
      wasteType: 'Dry Stalks',
      estimatedWeight: '1.5 tonnes',
      eta: '09:35 AM',
      status: DriverStopStatus.pending,
      isNext: false,
    ),
    DriverStop(
      order: 3,
      farmName: 'Muthoni Farm',
      location: 'Ruiru, Kiambu County',
      coordinates: const LatLng(-1.1465, 36.9602),
      distance: '12.1 km away',
      wasteType: 'Bagasse',
      estimatedWeight: '1.1 tonnes',
      eta: '10:20 AM',
      status: DriverStopStatus.pending,
      isNext: false,
    ),
    DriverStop(
      order: 4,
      farmName: 'Wanjiru Farm',
      location: 'Githunguri, Kiambu County',
      coordinates: const LatLng(-1.0500, 36.7833),
      distance: '9.4 km away',
      wasteType: 'Maize Husks',
      estimatedWeight: '1.0 tonnes',
      eta: '11:05 AM',
      status: DriverStopStatus.pending,
      isNext: false,
    ),
  ];

  static DriverStop? get nextStop {
    final activeStops = stops.where((stop) => stop.isNext).toList();
    if (activeStops.isEmpty) return null;
    return activeStops.first;
  }

  static int get completedCount {
    return stops.where((stop) => stop.status == DriverStopStatus.completed).length;
  }

  static int get rejectedCount {
    return stops.where((stop) => stop.status == DriverStopStatus.rejected).length;
  }

  static void completeCurrentStop() {
    final current = nextStop;
    if (current == null) return;

    current.status = DriverStopStatus.completed;
    current.isNext = false;

    _loadNextPendingStop();
  }

  static void rejectCurrentStop() {
    final current = nextStop;
    if (current == null) return;

    current.status = DriverStopStatus.rejected;
    current.isNext = false;

    _loadNextPendingStop();
  }

  static void _loadNextPendingStop() {
    final pendingStops = stops.where((stop) {
      return stop.status == DriverStopStatus.pending;
    }).toList();

    if (pendingStops.isEmpty) return;

    pendingStops.first.status = DriverStopStatus.ready;
    pendingStops.first.isNext = true;
  }

  static void resetRoute() {
    for (final stop in stops) {
      stop.status = DriverStopStatus.pending;
      stop.isNext = false;
    }

    stops.first.status = DriverStopStatus.ready;
    stops.first.isNext = true;
  }
}
