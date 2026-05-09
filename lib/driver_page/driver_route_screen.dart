import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'driver_ui.dart';

class DriverRouteScreen extends StatelessWidget {
  const DriverRouteScreen({super.key});

  static const LatLng currentLocation = LatLng(-1.286389, 36.817223);

  static final List<RouteStop> stops = [
    RouteStop(
      order: 1,
      farmName: 'Baraka Farm',
      location: 'Kikuyu, Kiambu County',
      coordinates: const LatLng(-1.2459, 36.6635),
      wasteType: 'Dry Stalks',
      weight: '1.2 tonnes',
      eta: '08:40 AM',
      status: RouteStopStatus.ready,
      isNext: true,
    ),
    RouteStop(
      order: 2,
      farmName: 'Green Valley Farm',
      location: 'Thika, Kiambu County',
      coordinates: const LatLng(-1.0333, 37.0693),
      wasteType: 'Dry Stalks',
      weight: '1.5 tonnes',
      eta: '09:35 AM',
      status: RouteStopStatus.pending,
      isNext: false,
    ),
    RouteStop(
      order: 3,
      farmName: 'Muthoni Farm',
      location: 'Ruiru, Kiambu County',
      coordinates: const LatLng(-1.1465, 36.9602),
      wasteType: 'Bagasse',
      weight: '1.1 tonnes',
      eta: '10:20 AM',
      status: RouteStopStatus.pending,
      isNext: false,
    ),
    RouteStop(
      order: 4,
      farmName: 'Wanjiru Farm',
      location: 'Githunguri, Kiambu County',
      coordinates: const LatLng(-1.0500, 36.7833),
      wasteType: 'Maize Husks',
      weight: '1.0 tonnes',
      eta: '11:05 AM',
      status: RouteStopStatus.completed,
      isNext: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final nextStop = stops.firstWhere((stop) => stop.isNext);
    final routePoints = [
      currentLocation,
      ...stops.map((stop) => stop.coordinates),
    ];

    return DriverPage(
      title: 'Full Route',
      selectedIndex: 1,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _RouteSummaryCard(stops: stops),
          AppCard(
            padding: EdgeInsets.zero,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: 310,
                child: FlutterMap(
                  options: const MapOptions(
                    initialCenter: currentLocation,
                    initialZoom: 9.8,
                    interactionOptions: InteractionOptions(
                      flags: InteractiveFlag.drag |
                          InteractiveFlag.pinchZoom |
                          InteractiveFlag.doubleTapZoom,
                    ),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.agriwasteconnect.driver',
                    ),
                    PolylineLayer(
                      polylines: [
                        Polyline(
                          points: routePoints,
                          strokeWidth: 4.5,
                          color: DriverColors.green,
                        ),
                      ],
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          width: 52,
                          height: 52,
                          point: currentLocation,
                          child: const _CurrentLocationMarker(),
                        ),
                        ...stops.map(
                          (stop) => Marker(
                            width: 52,
                            height: 52,
                            point: stop.coordinates,
                            child: GestureDetector(
                              onTap: () {
                                _showStopDetails(context, stop);
                              },
                              child: _StopMapMarker(stop: stop),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          _NextDestinationCard(stop: nextStop),
          const Text(
            'Route Stops',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          ...stops.map((stop) => _RouteStopCard(stop: stop)),
          const SizedBox(height: 8),
          PrimaryBtn(
            text: 'START NAV TO NEXT STOP',
            icon: Icons.navigation,
            onPressed: () {
              Navigator.pushNamed(context, '/arrival');
            },
          ),
        ],
      ),
    );
  }

  static void _showStopDetails(BuildContext context, RouteStop stop) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: DriverColors.lightGreen,
                child: Text(
                  stop.order.toString(),
                  style: const TextStyle(
                    color: DriverColors.green,
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                stop.farmName,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(stop.location),
              const SizedBox(height: 14),
              AppCard(
                child: Column(
                  children: [
                    _InfoRow(label: 'Waste Type', value: stop.wasteType),
                    _InfoRow(label: 'Estimated Weight', value: stop.weight),
                    _InfoRow(label: 'ETA', value: stop.eta),
                    _InfoRow(label: 'Status', value: stop.status.label),
                  ],
                ),
              ),
              PrimaryBtn(
                text: 'GO TO THIS STOP',
                icon: Icons.navigation,
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/arrival');
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

enum RouteStopStatus { ready, pending, completed }

extension RouteStopStatusText on RouteStopStatus {
  String get label {
    switch (this) {
      case RouteStopStatus.ready:
        return 'Ready';
      case RouteStopStatus.pending:
        return 'Pending';
      case RouteStopStatus.completed:
        return 'Completed';
    }
  }

  Color get color {
    switch (this) {
      case RouteStopStatus.ready:
        return DriverColors.green;
      case RouteStopStatus.pending:
        return DriverColors.orange;
      case RouteStopStatus.completed:
        return DriverColors.green;
    }
  }

  Color get background {
    switch (this) {
      case RouteStopStatus.ready:
        return DriverColors.lightGreen;
      case RouteStopStatus.pending:
        return DriverColors.lightOrange;
      case RouteStopStatus.completed:
        return DriverColors.lightGreen;
    }
  }

  IconData get icon {
    switch (this) {
      case RouteStopStatus.ready:
        return Icons.radio_button_checked;
      case RouteStopStatus.pending:
        return Icons.schedule;
      case RouteStopStatus.completed:
        return Icons.check_circle;
    }
  }
}

class RouteStop {
  final int order;
  final String farmName;
  final String location;
  final LatLng coordinates;
  final String wasteType;
  final String weight;
  final String eta;
  final RouteStopStatus status;
  final bool isNext;

  const RouteStop({
    required this.order,
    required this.farmName,
    required this.location,
    required this.coordinates,
    required this.wasteType,
    required this.weight,
    required this.eta,
    required this.status,
    required this.isNext,
  });
}

class _RouteSummaryCard extends StatelessWidget {
  final List<RouteStop> stops;

  const _RouteSummaryCard({required this.stops});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: const [
          Expanded(
            child: _RouteMetric(
              icon: Icons.pin_drop,
              value: '4',
              label: 'Total Stops',
            ),
          ),
          Expanded(
            child: _RouteMetric(
              icon: Icons.scale,
              value: '4.8',
              label: 'Tonnes',
            ),
          ),
          Expanded(
            child: _RouteMetric(
              icon: Icons.alt_route,
              value: '32.6',
              label: 'KM',
            ),
          ),
          Expanded(
            child: _RouteMetric(
              icon: Icons.schedule,
              value: '1h40',
              label: 'Time',
            ),
          ),
        ],
      ),
    );
  }
}

class _RouteMetric extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _RouteMetric({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: DriverColors.green),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: DriverColors.green,
            fontWeight: FontWeight.w900,
            fontSize: 22,
          ),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }
}

class _CurrentLocationMarker extends StatelessWidget {
  const _CurrentLocationMarker();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blue,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 8,
          ),
        ],
      ),
      child: const Icon(Icons.local_shipping, color: Colors.white, size: 24),
    );
  }
}

class _StopMapMarker extends StatelessWidget {
  final RouteStop stop;

  const _StopMapMarker({required this.stop});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: stop.status.color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 8,
          ),
        ],
      ),
      child: Center(
        child: Text(
          stop.order.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class _NextDestinationCard extends StatelessWidget {
  final RouteStop stop;

  const _NextDestinationCard({required this.stop});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: DriverColors.paleGreen,
      border: Border.all(color: DriverColors.green, width: 2),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 28,
            backgroundColor: DriverColors.lightGreen,
            child: Icon(Icons.navigation, color: DriverColors.green),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  const TextSpan(
                    text: 'Next Destination\n',
                    style: TextStyle(
                      color: DriverColors.green,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  TextSpan(
                    text: '${stop.farmName}\n',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                  TextSpan(text: '${stop.location} • ETA ${stop.eta}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RouteStopCard extends StatelessWidget {
  final RouteStop stop;

  const _RouteStopCard({required this.stop});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: stop.isNext ? DriverColors.paleGreen : Colors.white,
      border: stop.isNext
          ? Border.all(color: DriverColors.green, width: 1.5)
          : null,
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: stop.status.color,
            child: Text(
              stop.order.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const CircleAvatar(
            backgroundColor: DriverColors.lightGreen,
            child: Icon(Icons.eco, color: DriverColors.green),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${stop.farmName}\n',
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                    ),
                  ),
                  TextSpan(text: '${stop.location}\n'),
                  TextSpan(
                    text: '${stop.wasteType} • ${stop.weight}',
                    style: const TextStyle(color: DriverColors.grey),
                  ),
                ],
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              StatusPill(
                text: stop.status.label,
                textColor: stop.status.color,
                bgColor: stop.status.background,
                icon: stop.status.icon,
              ),
              const SizedBox(height: 6),
              Text(stop.eta),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}