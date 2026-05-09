import 'package:flutter/material.dart';
import 'driver_ui.dart';

class OfflineModeScreen extends StatelessWidget {
  const OfflineModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DriverPage(
      title: 'Offline Mode',
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const AppCard(color: DriverColors.lightOrange, child: Text('⚠ OFFLINE MODE\nNo internet detected. You can still complete all pickups.')),
            const Icon(Icons.cloud_off, size: 100, color: DriverColors.green),
            const AppCard(child: Text('Waiting to sync: 3 transactions')),
            PrimaryBtn(text: 'CONTINUE OFFLINE', icon: Icons.wifi_off, onPressed: () => Navigator.pop(context)),
            const SizedBox(height: 10),
            OutlineBtn(text: 'TRY RECONNECT', icon: Icons.refresh, onPressed: null),
          ],
        ),
      ),
    );
  }
}
