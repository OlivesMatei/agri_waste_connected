import 'package:flutter/material.dart';

import 'driver_ui.dart';

class WeighInScreen extends StatefulWidget {
  const WeighInScreen({super.key});

  @override
  State<WeighInScreen> createState() => _WeighInScreenState();
}

class _WeighInScreenState extends State<WeighInScreen> {
  String enteredWeight = '';
  final double pricePerKg = 5.00;

  double get weightKg => double.tryParse(enteredWeight) ?? 0;
  double get payout => weightKg * pricePerKg;
  bool get canConfirm => weightKg >= 1;

  void addValue(String value) {
    setState(() {
      if (value == '.') {
        if (enteredWeight.contains('.')) return;
        if (enteredWeight.isEmpty) {
          enteredWeight = '0.';
          return;
        }
      }

      if (enteredWeight == '0' && value != '.') {
        enteredWeight = value;
      } else {
        enteredWeight += value;
      }
    });
  }

  void backspace() {
    setState(() {
      if (enteredWeight.isEmpty) return;
      enteredWeight = enteredWeight.substring(0, enteredWeight.length - 1);
    });
  }

  void clearWeight() {
    setState(() {
      enteredWeight = '';
    });
  }

  void confirmWeight() {
    if (!canConfirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter at least 1 kg before confirming.'),
          backgroundColor: DriverColors.red,
        ),
      );
      return;
    }

    Navigator.pushNamed(context, '/quality-check');
  }

  @override
  Widget build(BuildContext context) {
    return DriverPage(
      title: 'WEIGH-IN',
      selectedIndex: 2,
      showBack: true,
      showNav: false,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            child: Row(
              children: const [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: DriverColors.lightGreen,
                  child: Icon(
                    Icons.monitor_weight,
                    color: DriverColors.green,
                    size: 34,
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Baraka Farm\n',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        TextSpan(text: 'Waste Type: Dry Stalks\n'),
                        TextSpan(
                          text: 'Enter actual collected weight in kilograms',
                          style: TextStyle(color: DriverColors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          AppCard(
            color: DriverColors.paleGreen,
            border: Border.all(color: DriverColors.green, width: 1.2),
            child: Column(
              children: [
                const Text(
                  'Actual Weight Collected',
                  style: TextStyle(
                    color: DriverColors.green,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 12),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: enteredWeight.isEmpty ? '0' : enteredWeight,
                        style: const TextStyle(
                          color: DriverColors.green,
                          fontSize: 76,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const TextSpan(
                        text: ' kg',
                        style: TextStyle(
                          color: DriverColors.grey,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: DriverColors.lightGreen,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    'Current price: KSh ${pricePerKg.toStringAsFixed(2)}/kg  →  Payout: KSh ${payout.toStringAsFixed(0)}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: DriverColors.green,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),

          AppCard(
            child: Column(
              children: [
                numberRow(['1', '2', '3']),
                const SizedBox(height: 10),
                numberRow(['4', '5', '6']),
                const SizedBox(height: 10),
                numberRow(['7', '8', '9']),
                const SizedBox(height: 10),
                Row(
                  children: [
                    keyButton('.', () => addValue('.')),
                    const SizedBox(width: 10),
                    keyButton('0', () => addValue('0')),
                    const SizedBox(width: 10),
                    iconKeyButton(Icons.backspace, backspace),
                  ],
                ),
                const SizedBox(height: 12),
                OutlineBtn(
                  text: 'CLEAR WEIGHT',
                  icon: Icons.clear,
                  color: DriverColors.grey,
                  onPressed: clearWeight,
                ),
              ],
            ),
          ),

          AppCard(
            color: DriverColors.lightOrange,
            border: Border.all(color: DriverColors.orange.withOpacity(0.5)),
            child: const Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: DriverColors.orange),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'The driver-recorded weight determines the farmer payment. Confirm only after checking the scale.',
                    style: TextStyle(height: 1.4),
                  ),
                ),
              ],
            ),
          ),

          PrimaryBtn(
            text: 'CONFIRM WEIGHT',
            icon: Icons.check_circle,
            onPressed: canConfirm ? confirmWeight : null,
          ),
        ],
      ),
    );
  }

  Widget numberRow(List<String> values) {
    return Row(
      children: [
        for (int i = 0; i < values.length; i++) ...[
          keyButton(values[i], () => addValue(values[i])),
          if (i != values.length - 1) const SizedBox(width: 10),
        ],
      ],
    );
  }

  Widget keyButton(String text, VoidCallback onPressed) {
    return Expanded(
      child: SizedBox(
        height: 66,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            side: BorderSide(color: Colors.grey.shade300),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }

  Widget iconKeyButton(IconData icon, VoidCallback onPressed) {
    return Expanded(
      child: SizedBox(
        height: 66,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: DriverColors.red,
            side: BorderSide(color: Colors.grey.shade300),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: onPressed,
          child: Icon(icon, size: 28),
        ),
      ),
    );
  }
}
