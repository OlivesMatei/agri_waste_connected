import 'package:flutter/material.dart';

import 'driver_ui.dart';
import 'driver_trip_state.dart';

class PaymentConfirmationScreen extends StatelessWidget {
  const PaymentConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stop = DriverTripState.nextStop;

    return DriverPage(
      title: 'Payment Confirmation',
      selectedIndex: 2,
      showBack: false,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 10),
          const CircleAvatar(
            radius: 50,
            backgroundColor: DriverColors.lightGreen,
            child: Icon(
              Icons.check_circle,
              color: DriverColors.green,
              size: 72,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'PAYMENT SENT!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: DriverColors.green,
              fontSize: 31,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            stop == null
                ? 'The payment has been confirmed.'
                : 'Payment has been successfully sent for ${stop.farmName}.',
            textAlign: TextAlign.center,
            style: const TextStyle(color: DriverColors.grey),
          ),
          const SizedBox(height: 20),

          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Payment Summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Divider(height: 24),
                _PaymentRow(label: 'Farmer / Farm', value: stop?.farmName ?? 'Current Farmer'),
                const _PaymentRow(label: 'Amount Paid', value: 'KES 2,880.00'),
                const _PaymentRow(label: 'M-Pesa Reference', value: 'PGT8X9L7H2'),
                const _PaymentRow(label: 'Timestamp', value: 'Today, 08:45 AM'),
              ],
            ),
          ),

          AppCard(
            color: DriverColors.paleGreen,
            border: Border.all(color: DriverColors.lightGreen),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Transaction Summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: DriverColors.green,
                  ),
                ),
                const Divider(height: 24),
                _PaymentRow(label: 'Waste Type', value: stop?.wasteType ?? 'Dry Stalks'),
                const _PaymentRow(label: 'Final Weight', value: '1.20 tonnes'),
                const _PaymentRow(label: 'Price Per Kg', value: 'KES 2.40'),
                const Divider(height: 24),
                const _PaymentRow(
                  label: 'Total Paid',
                  value: 'KES 2,880.00',
                  highlight: true,
                ),
              ],
            ),
          ),

          AppCard(
            child: Row(
              children: const [
                CircleAvatar(
                  backgroundColor: DriverColors.green,
                  child: Icon(Icons.sms, color: Colors.white),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'SMS confirmation sent to the farmer. They have been notified of the payment.',
                    style: TextStyle(height: 1.4),
                  ),
                ),
              ],
            ),
          ),

          PrimaryBtn(
            text: 'NEXT PICKUP',
            icon: Icons.arrow_forward,
            onPressed: () {
              DriverTripState.completeCurrentStop();

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Trip marked as done. Loading next pickup.'),
                  backgroundColor: DriverColors.green,
                ),
              );

              Navigator.pushNamedAndRemoveUntil(
                context,
                '/driver-home',
                (route) => false,
              );
            },
          ),

          const SizedBox(height: 10),

          OutlineBtn(
            text: 'END ROUTE',
            icon: Icons.flag,
            color: DriverColors.grey,
            onPressed: () {
              DriverTripState.completeCurrentStop();

              Navigator.pushNamedAndRemoveUntil(
                context,
                '/driver-home',
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _PaymentRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: DriverColors.grey),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: highlight ? DriverColors.green : Colors.black87,
              fontWeight: FontWeight.w900,
              fontSize: highlight ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }
}