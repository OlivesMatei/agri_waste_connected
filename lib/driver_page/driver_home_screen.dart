import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'driver_ui.dart';
import 'driver_trip_state.dart';

class DriverHomeScreen extends StatelessWidget {
  const DriverHomeScreen({super.key});

  static const LatLng mapCenter = LatLng(-1.2459, 36.6635);

  @override
  Widget build(BuildContext context) {
    final stops = DriverTripState.stops;
    final nextStop = DriverTripState.nextStop;

    return DriverPage(
      title: 'Driver Home',
      selectedIndex: 0,
      child: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(milliseconds: 600));
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const _DriverHeader(),
            _MissionSummaryCard(stops: stops),
            if (nextStop != null)
              _NextPickupCard(stop: nextStop)
            else
              const _NoActivePickupCard(),
            const _UpcomingEventsCard(),
            _RouteProgressCard(stops: stops),
            _AllStopsCard(stops: stops),
            const SizedBox(height: 8),
            PrimaryBtn(
              text: 'VIEW FULL ROUTE',
              icon: Icons.map_outlined,
              onPressed: () {
                Navigator.pushNamed(context, '/driver-route');
              },
            ),
            const SizedBox(height: 10),
            OutlineBtn(
              text: 'RESET DEMO ROUTE',
              icon: Icons.refresh,
              color: DriverColors.grey,
              onPressed: () {
                DriverTripState.resetRoute();

                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/driver-home',
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DriverHeader extends StatelessWidget {
  const _DriverHeader();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: const [
          CircleAvatar(
            radius: 36,
            backgroundColor: DriverColors.lightGreen,
            child: Icon(
              Icons.local_shipping,
              color: DriverColors.green,
              size: 38,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Good morning, James\n',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 22,
                    ),
                  ),
                  TextSpan(text: 'Truck KDM 214B\n'),
                  TextSpan(text: 'Capacity: 6 tonnes'),
                ],
              ),
            ),
          ),
          StatusPill(
            text: 'Online',
            textColor: DriverColors.green,
            bgColor: DriverColors.lightGreen,
            icon: Icons.wifi,
          ),
        ],
      ),
    );
  }
}

class _MissionSummaryCard extends StatelessWidget {
  final List<DriverStop> stops;

  const _MissionSummaryCard({required this.stops});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Today's Route",
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _MetricBox(
                  icon: Icons.pin_drop,
                  value: stops.length.toString(),
                  label: 'Total stops',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MetricBox(
                  icon: Icons.check_circle,
                  value: DriverTripState.completedCount.toString(),
                  label: 'Done',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MetricBox(
                  icon: Icons.block,
                  value: DriverTripState.rejectedCount.toString(),
                  label: 'Rejected',
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _WorkingMap(stops: stops),
          const SizedBox(height: 12),
          Row(
            children: const [
              Icon(Icons.cloud_done, color: DriverColors.green),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Offline ready • Route cached at 07:45',
                  style: TextStyle(color: DriverColors.grey),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricBox extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _MetricBox({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 92,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: DriverColors.lightGreen,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: DriverColors.green),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: DriverColors.green,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _WorkingMap extends StatelessWidget {
  final List<DriverStop> stops;

  const _WorkingMap({required this.stops});

  @override
  Widget build(BuildContext context) {
    final points = stops.map((stop) => stop.coordinates).toList();

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: 230,
        child: FlutterMap(
          options: const MapOptions(
            initialCenter: DriverHomeScreen.mapCenter,
            initialZoom: 10.2,
            interactionOptions: InteractionOptions(
              flags: InteractiveFlag.drag |
                  InteractiveFlag.pinchZoom |
                  InteractiveFlag.doubleTapZoom,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.agriwasteconnect.driver',
            ),
            PolylineLayer(
              polylines: [
                Polyline(
                  points: points,
                  strokeWidth: 4,
                  color: DriverColors.green,
                ),
              ],
            ),
            MarkerLayer(
              markers: stops.map((stop) {
                return Marker(
                  width: 46,
                  height: 46,
                  point: stop.coordinates,
                  child: _MapMarker(stop: stop),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapMarker extends StatelessWidget {
  final DriverStop stop;

  const _MapMarker({required this.stop});

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(stop.status);

    return Container(
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 6,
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

class _NextPickupCard extends StatelessWidget {
  final DriverStop stop;

  const _NextPickupCard({required this.stop});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: DriverColors.paleGreen,
      border: Border.all(color: DriverColors.green, width: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Next Pickup',
            style: TextStyle(
              color: DriverColors.green,
              fontWeight: FontWeight.w900,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundColor: DriverColors.lightGreen,
                child: Icon(Icons.eco, color: DriverColors.green, size: 30),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${stop.farmName}\n',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 19,
                        ),
                      ),
                      TextSpan(text: '${stop.location}\n'),
                      TextSpan(
                        text: stop.distance,
                        style: const TextStyle(color: DriverColors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('ETA'),
                  Text(
                    stop.eta,
                    style: const TextStyle(
                      color: DriverColors.green,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          const EmptyContainerBox(
            title: 'No event image',
            message: 'Farm image/photo container is ready',
            icon: Icons.image,
            height: 118,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Waste Type\n${stop.wasteType}',
                  style: const TextStyle(height: 1.4),
                ),
              ),
              Expanded(
                child: Text(
                  'Est. Weight\n${stop.estimatedWeight}',
                  style: const TextStyle(height: 1.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          PrimaryBtn(
            text: 'START NAV',
            icon: Icons.navigation,
            onPressed: () {
              Navigator.pushNamed(context, '/arrival');
            },
          ),
        ],
      ),
    );
  }
}

class _NoActivePickupCard extends StatelessWidget {
  const _NoActivePickupCard();

  @override
  Widget build(BuildContext context) {
    return const AppCard(
      child: EmptyContainerBox(
        title: 'Route Complete',
        message: 'All pickup points are completed or rejected.',
        icon: Icons.check_circle,
        height: 130,
      ),
    );
  }
}

class _UpcomingEventsCard extends StatelessWidget {
  const _UpcomingEventsCard();

  @override
  Widget build(BuildContext context) {
    return const AppCard(
      child: EmptyContainerBox(
        title: 'No upcoming event',
        message: 'Event container is ready for dispatch updates',
        icon: Icons.event_available,
        height: 118,
      ),
    );
  }
}

class _RouteProgressCard extends StatelessWidget {
  final List<DriverStop> stops;

  const _RouteProgressCard({required this.stops});

  @override
  Widget build(BuildContext context) {
    final total = stops.length;
    final done = DriverTripState.completedCount;
    final rejected = DriverTripState.rejectedCount;
    final processed = done + rejected;
    final progress = total == 0 ? 0.0 : processed / total;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Route Progress',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            minHeight: 12,
            borderRadius: BorderRadius.circular(20),
            color: DriverColors.green,
            backgroundColor: DriverColors.lightGrey,
          ),
          const SizedBox(height: 12),
          Text(
            '$processed of $total stops processed • $done completed • $rejected rejected',
            style: const TextStyle(color: DriverColors.grey),
          ),
        ],
      ),
    );
  }
}

class _AllStopsCard extends StatelessWidget {
  final List<DriverStop> stops;

  const _AllStopsCard({required this.stops});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pickup Points',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          ...stops.map((stop) => _StopRow(stop: stop)),
        ],
      ),
    );
  }
}

class _StopRow extends StatelessWidget {
  final DriverStop stop;

  const _StopRow({required this.stop});

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(stop.status);
    final bgColor = _statusBackground(stop.status);
    final label = _statusLabel(stop.status);
    final icon = _statusIcon(stop.status);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Text(
              stop.order.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
              ),
            ),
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
                    text: '${stop.wasteType} • ${stop.estimatedWeight}',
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
                text: label,
                textColor: color,
                bgColor: bgColor,
                icon: icon,
              ),
              const SizedBox(height: 6),
              if (stop.isNext)
                const Text(
                  'Current',
                  style: TextStyle(
                    color: DriverColors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                )
              else
                Text(
                  stop.eta,
                  style: const TextStyle(fontSize: 12),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

Color _statusColor(DriverStopStatus status) {
  switch (status) {
    case DriverStopStatus.ready:
      return DriverColors.green;
    case DriverStopStatus.pending:
      return DriverColors.orange;
    case DriverStopStatus.completed:
      return DriverColors.green;
    case DriverStopStatus.rejected:
      return DriverColors.red;
  }
}

Color _statusBackground(DriverStopStatus status) {
  switch (status) {
    case DriverStopStatus.ready:
      return DriverColors.lightGreen;
    case DriverStopStatus.pending:
      return DriverColors.lightOrange;
    case DriverStopStatus.completed:
      return DriverColors.lightGreen;
    case DriverStopStatus.rejected:
      return DriverColors.lightRedSafe;
  }
}

String _statusLabel(DriverStopStatus status) {
  switch (status) {
    case DriverStopStatus.ready:
      return 'Ready';
    case DriverStopStatus.pending:
      return 'Pending';
    case DriverStopStatus.completed:
      return 'Done';
    case DriverStopStatus.rejected:
      return 'Rejected';
  }
}

IconData _statusIcon(DriverStopStatus status) {
  switch (status) {
    case DriverStopStatus.ready:
      return Icons.radio_button_checked;
    case DriverStopStatus.pending:
      return Icons.schedule;
    case DriverStopStatus.completed:
      return Icons.check_circle;
    case DriverStopStatus.rejected:
      return Icons.block;
  }
}