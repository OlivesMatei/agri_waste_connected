import 'package:flutter/material.dart';

import 'driver_ui.dart';
import 'driver_trip_state.dart';

class ArrivalScreen extends StatelessWidget {
  const ArrivalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stop = DriverTripState.nextStop;

    if (stop == null) {
      return DriverPage(
        title: 'Arrival',
        selectedIndex: 2,
        showBack: true,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            AppCard(
              child: Text(
                'No active pickup available. Return to Home to view route status.',
              ),
            ),
          ],
        ),
      );
    }

    return DriverPage(
      title: 'Arrival',
      selectedIndex: 2,
      showBack: true,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            color: DriverColors.green,
            child: Row(
              children: const [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.location_on,
                    color: DriverColors.green,
                    size: 36,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'YOU HAVE ARRIVED\n',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 20,
                          ),
                        ),
                        TextSpan(
                          text: 'You are within 100 m of the farm.',
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          AppCard(
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: DriverColors.lightGreen,
                  child: Icon(
                    Icons.eco,
                    color: DriverColors.green,
                    size: 34,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${stop.farmName}\n',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        TextSpan(text: '${stop.location}\n'),
                        const TextSpan(
                          text: 'Pickup location confirmed',
                          style: TextStyle(color: DriverColors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const AppCard(
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: DriverColors.lightGreen,
                  child: Icon(Icons.person, color: DriverColors.green),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Farmer Details\n',
                          style: TextStyle(
                            color: DriverColors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: 'Mary Wanjiku\n',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        TextSpan(
                          text: '0712 345 678',
                          style: TextStyle(color: DriverColors.green),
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
                  'Listing Summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Divider(height: 24),
                _SummaryRow(label: 'Waste Type', value: stop.wasteType),
                _SummaryRow(label: 'Estimated Quantity', value: stop.estimatedWeight),
                const _SummaryRow(label: 'Ticket Number', value: 'AG-38492'),
                const _SummaryRow(label: 'Listed At', value: 'Today, 07:45 AM'),
              ],
            ),
          ),

          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Photo of Waste',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                const EmptyContainerBox(
                  title: 'No event image',
                  message: 'Waste photo container is ready',
                  icon: Icons.camera_alt,
                  height: 145,
                ),
                const SizedBox(height: 14),
                PrimaryBtn(
                  text: 'TAKE PHOTO',
                  icon: Icons.camera_alt,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Camera will be connected later'),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                OutlineBtn(
                  text: 'RECORD WEIGHT',
                  icon: Icons.monitor_weight,
                  onPressed: () {
                    Navigator.pushNamed(context, '/weigh-in');
                  },
                ),
              ],
            ),
          ),

          OutlineBtn(
            text: 'REJECT LOAD',
            icon: Icons.block,
            color: DriverColors.red,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RejectLoadScreen(stop: stop),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class RejectLoadScreen extends StatefulWidget {
  final DriverStop stop;

  const RejectLoadScreen({
    super.key,
    required this.stop,
  });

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
    DriverTripState.rejectCurrentStop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${widget.stop.farmName} rejected. Moving to next pickup point.',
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
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.block,
                    color: DriverColors.red,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: 'Reject Load\n',
                          style: TextStyle(
                            color: DriverColors.red,
                            fontWeight: FontWeight.w900,
                            fontSize: 21,
                          ),
                        ),
                        TextSpan(
                          text:
                              'Rejecting ${widget.stop.farmName}. State reason and capture evidence.',
                          style: const TextStyle(color: DriverColors.grey),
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
                _RejectInfoRow(label: 'Farm', value: widget.stop.farmName),
                const _RejectInfoRow(label: 'Farmer', value: 'Mary Wanjiku'),
                const _RejectInfoRow(label: 'Ticket No.', value: 'AG-38492'),
                _RejectInfoRow(label: 'Waste Type', value: widget.stop.wasteType),
                _RejectInfoRow(label: 'Estimated Qty', value: widget.stop.estimatedWeight),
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
                              'Real camera upload will be connected later',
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

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({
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

class _RejectInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _RejectInfoRow({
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
