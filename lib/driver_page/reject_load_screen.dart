import 'package:flutter/material.dart';

import 'driver_ui.dart';
import 'driver_trip_state.dart';

class RejectLoadScreen extends StatefulWidget {
  const RejectLoadScreen({super.key});

  @override
  State<RejectLoadScreen> createState() => _RejectLoadScreenState();
}

class _RejectLoadScreenState extends State<RejectLoadScreen> {
  final TextEditingController notesController = TextEditingController();

  String selectedReason = 'Contaminated';
  bool photoTaken = false;

  final List<String> reasons = const [
    'Contaminated',
    'Not Agricultural',
    'Wrong Type',
    'Not at Location',
    'Too Wet',
    'Farmer Unavailable',
    'Other',
  ];

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  void submitRejection() {
    final rejectedStop = DriverTripState.nextStop;

    DriverTripState.rejectCurrentStop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          rejectedStop == null
              ? 'Load rejected. Returning to home.'
              : '${rejectedStop.farmName} rejected. Loading next pickup point.',
        ),
        backgroundColor: DriverColors.red,
      ),
    );

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/driver-home',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final stop = DriverTripState.nextStop;

    return DriverPage(
      title: 'Reject Load',
      selectedIndex: 2,
      showBack: true,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            color: DriverColors.lightRedSafe,
            border: Border.all(color: DriverColors.red, width: 1.5),
            child: Row(
              children: const [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.block,
                    color: DriverColors.red,
                    size: 32,
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Reject Load\n',
                          style: TextStyle(
                            color: DriverColors.red,
                            fontWeight: FontWeight.w900,
                            fontSize: 21,
                          ),
                        ),
                        TextSpan(
                          text:
                              'State the rejection reason and capture photo evidence.',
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Collection Details',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Divider(height: 24),
                _InfoRow(label: 'Farm', value: stop?.farmName ?? 'No active farm'),
                const _InfoRow(label: 'Farmer', value: 'Mary Wanjiku'),
                const _InfoRow(label: 'Ticket No.', value: 'AG-38492'),
                _InfoRow(label: 'Waste Type', value: stop?.wasteType ?? 'N/A'),
                _InfoRow(
                  label: 'Estimated Qty',
                  value: stop?.estimatedWeight ?? 'N/A',
                ),
              ],
            ),
          ),

          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reason for Rejection',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                ...reasons.map(
                  (reason) => RadioListTile<String>(
                    value: reason,
                    groupValue: selectedReason,
                    activeColor: DriverColors.green,
                    contentPadding: EdgeInsets.zero,
                    title: Text(reason),
                    onChanged: (value) {
                      if (value == null) return;
                      setState(() {
                        selectedReason = value;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Driver Notes',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText:
                        'Example: Waste pile contains plastic bags and wet material.',
                    filled: true,
                    fillColor: DriverColors.lightGrey,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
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
                const Text(
                  'Photo Evidence',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                photoTaken
                    ? Container(
                        height: 155,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: DriverColors.lightGreen,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: DriverColors.green),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: DriverColors.green,
                              size: 46,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Photo captured',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                color: DriverColors.green,
                              ),
                            ),
                            Text(
                              'Camera upload will be connected later',
                              style: TextStyle(color: DriverColors.grey),
                            ),
                          ],
                        ),
                      )
                    : const EmptyContainerBox(
                        title: 'No rejection photo',
                        message: 'Take a photo as rejection evidence',
                        icon: Icons.camera_alt,
                        height: 155,
                      ),
                const SizedBox(height: 14),
                PrimaryBtn(
                  text: photoTaken ? 'RETAKE PHOTO' : 'TAKE PHOTO',
                  icon: Icons.camera_alt,
                  onPressed: () {
                    setState(() {
                      photoTaken = true;
                    });
                  },
                ),
              ],
            ),
          ),

          PrimaryBtn(
            text: 'SUBMIT REJECTION',
            icon: Icons.send,
            onPressed: submitRejection,
          ),

          const SizedBox(height: 10),

          OutlineBtn(
            text: 'CANCEL',
            icon: Icons.close,
            color: DriverColors.grey,
            onPressed: () {
              Navigator.pop(context);
            },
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
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: DriverColors.grey),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
