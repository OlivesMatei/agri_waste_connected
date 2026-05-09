import 'package:flutter/material.dart';
import 'package:signature/signature.dart';

import 'driver_ui.dart';

class QualityCheckScreen extends StatefulWidget {
  const QualityCheckScreen({super.key});

  @override
  State<QualityCheckScreen> createState() => _QualityCheckScreenState();
}

class _QualityCheckScreenState extends State<QualityCheckScreen> {
  final TextEditingController notesController = TextEditingController(
    text: 'Clean, dry stalks. Good quality and ready for transport.',
  );

  late final SignatureController signatureController;

  String qualityChoice = 'good';

  double finalWeightTonnes = 1.20;
  double agreedPayout = 1440.00;

  @override
  void initState() {
    super.initState();

    signatureController = SignatureController(
      penStrokeWidth: 3,
      penColor: Colors.black,
      exportBackgroundColor: Colors.white,
      onDrawEnd: () {
        setState(() {});
      },
    );
  }

  @override
  void dispose() {
    notesController.dispose();
    signatureController.dispose();
    super.dispose();
  }

  bool get hasSignature => signatureController.isNotEmpty;

  void clearSignature() {
    signatureController.clear();
    setState(() {});
  }

  void completeAndPay() {
    if (!hasSignature) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please ask the farmer to sign before continuing.'),
          backgroundColor: DriverColors.red,
        ),
      );
      return;
    }

    Navigator.pushNamed(context, '/payment-confirmation');
  }

  @override
  Widget build(BuildContext context) {
    return DriverPage(
      title: 'Quality Check & Farmer Signature',
      selectedIndex: 2,
      showBack: true,
      showNav: false,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _stepBadge('1'),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Quality Check',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w900,
                          color: DriverColors.green,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Padding(
                  padding: EdgeInsets.only(left: 54),
                  child: Text(
                    'Confirm the quality of the collected agri-waste.',
                    style: TextStyle(
                      color: DriverColors.grey,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: SizedBox(
                          height: 165,
                          child: Image.network(
                            'https://images.unsplash.com/photo-1500382017468-9049fed747ef?auto=format&fit=crop&w=900&q=80',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const EmptyContainerBox(
                                title: 'No image available',
                                message: 'Waste image container is ready',
                                icon: Icons.image_outlined,
                                height: 165,
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 6,
                      child: Column(
                        children: [
                          qualityOption(
                            value: 'good',
                            title: 'Yes, good quality',
                            subtitle: 'Accept at agreed price',
                          ),
                          const SizedBox(height: 20),
                          qualityOption(
                            value: 'downgrade',
                            title: 'No, downgrade price',
                            subtitle: 'Quality not as expected',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text(
                  'Notes (optional)',
                  style: TextStyle(
                    color: DriverColors.green,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),

                TextField(
                  controller: notesController,
                  maxLines: 4,
                  maxLength: 200,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    hintText: 'Enter quality notes here...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.grey.shade400),
                    ),
                  ),
                ),
              ],
            ),
          ),

          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _stepBadge('2'),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Farmer signs below / Sahihi ya Mkulima',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                          color: DriverColors.green,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Padding(
                  padding: EdgeInsets.only(left: 54),
                  child: Text(
                    'Please sign to confirm quality and final payment.',
                    style: TextStyle(
                      color: DriverColors.grey,
                      fontSize: 15,
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                Container(
                  height: 190,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: DriverColors.green,
                      width: 2,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Signature(
                      controller: signatureController,
                      backgroundColor: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Center(
                  child: TextButton.icon(
                    onPressed: clearSignature,
                    icon: const Icon(
                      Icons.cleaning_services_outlined,
                      color: DriverColors.green,
                    ),
                    label: const Text(
                      'Clear signature',
                      style: TextStyle(
                        color: DriverColors.green,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          AppCard(
            color: DriverColors.paleGreen,
            border: Border.all(color: DriverColors.lightGreen, width: 1.5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Summary',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    color: DriverColors.green,
                  ),
                ),
                const SizedBox(height: 16),

                summaryRow(
                  icon: Icons.scale,
                  label: 'Final Weight',
                  value: '${finalWeightTonnes.toStringAsFixed(2)} tonnes',
                ),

                const Divider(height: 24),

                summaryRow(
                  icon: Icons.payments,
                  label: 'Final Payout',
                  value: 'KES ${agreedPayout.toStringAsFixed(0)}',
                  highlight: true,
                ),

                const SizedBox(height: 12),

                const Text(
                  'Payout includes all agreed adjustments.',
                  style: TextStyle(
                    color: DriverColors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          PrimaryBtn(
            text: 'COMPLETE & PAY',
            icon: Icons.account_balance_wallet,
            onPressed: completeAndPay,
          ),
        ],
      ),
    );
  }

  Widget _stepBadge(String step) {
    return Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(
        color: DriverColors.green,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          step,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  Widget qualityOption({
    required String value,
    required String title,
    required String subtitle,
  }) {
    final selected = qualityChoice == value;

    return InkWell(
      onTap: () {
        setState(() {
          qualityChoice = value;

          if (value == 'good') {
            agreedPayout = 1440.00;
          } else {
            agreedPayout = 1200.00;
          }
        });
      },
      borderRadius: BorderRadius.circular(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2),
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? DriverColors.green : Colors.grey,
                width: 2.5,
              ),
            ),
            child: selected
                ? const Center(
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: DriverColors.green,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: DriverColors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget summaryRow({
    required IconData icon,
    required String label,
    required String value,
    bool highlight = false,
  }) {
    return Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: DriverColors.lightGreen,
          child: Icon(
            icon,
            color: DriverColors.green,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 15),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: highlight ? 19 : 15,
            fontWeight: FontWeight.w900,
            color: highlight ? DriverColors.green : Colors.black87,
          ),
        ),
      ],
    );
  }
}
