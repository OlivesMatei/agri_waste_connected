import 'package:flutter/material.dart';

import 'driver_ui.dart';
import 'driver_trip_state.dart';

class RoutineEvaluationScreen extends StatefulWidget {
  const RoutineEvaluationScreen({super.key});

  @override
  State<RoutineEvaluationScreen> createState() =>
      _RoutineEvaluationScreenState();
}

class _RoutineEvaluationScreenState extends State<RoutineEvaluationScreen> {
  final TextEditingController remarksController = TextEditingController(
    text: 'Material is clean and well packed. Access road is slightly uneven near the entrance.',
  );

  String moistureLevel = 'Good';
  String contamination = 'Low';
  String packaging = 'Good';
  String accessRoad = 'Moderate';
  String safetyCheck = 'Pass';

  int get score {
    int total = 0;

    total += _scoreValue(moistureLevel);
    total += _scoreValue(contamination, reverse: true);
    total += _scoreValue(packaging);
    total += _scoreValue(accessRoad);
    total += _scoreValue(safetyCheck);

    return ((total / 15) * 100).round();
  }

  int _scoreValue(String value, {bool reverse = false}) {
    if (reverse) {
      if (value == 'Low') return 3;
      if (value == 'Medium') return 2;
      return 1;
    }

    if (value == 'Good' || value == 'Pass') return 3;
    if (value == 'Moderate' || value == 'Needs Attention') return 2;
    return 1;
  }

  @override
  void dispose() {
    remarksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stop = DriverTripState.nextStop;

    return DriverPage(
      title: 'Routine Evaluation',
      selectedIndex: 2,
      showBack: true,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            color: DriverColors.paleGreen,
            border: Border.all(color: DriverColors.lightGreen, width: 1.4),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 34,
                  backgroundColor: DriverColors.lightGreen,
                  child: Icon(
                    Icons.assignment_turned_in,
                    color: DriverColors.green,
                    size: 36,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${stop?.farmName ?? 'Green Valley Farm'}\n',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            color: DriverColors.green,
                          ),
                        ),
                        TextSpan(
                          text: '${stop?.location ?? 'Thika, Kiambu County'}\n',
                        ),
                        const TextSpan(
                          text: 'Ticket No. TKM-2418-0723',
                          style: TextStyle(color: DriverColors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Today',
                      style: TextStyle(
                        color: DriverColors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '08:40 AM',
                      style: TextStyle(
                        color: DriverColors.green,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Evaluation Checklist',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: DriverColors.green,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Assess the pickup condition before completing this task.',
                  style: TextStyle(color: DriverColors.grey),
                ),
                const SizedBox(height: 18),

                _choiceSection(
                  title: '1. Moisture Level',
                  selected: moistureLevel,
                  options: const ['Good', 'Moderate', 'Poor'],
                  onChanged: (value) {
                    setState(() => moistureLevel = value);
                  },
                ),

                _choiceSection(
                  title: '2. Contamination',
                  selected: contamination,
                  options: const ['Low', 'Medium', 'High'],
                  onChanged: (value) {
                    setState(() => contamination = value);
                  },
                ),

                _choiceSection(
                  title: '3. Packaging / Loading Condition',
                  selected: packaging,
                  options: const ['Good', 'Moderate', 'Poor'],
                  onChanged: (value) {
                    setState(() => packaging = value);
                  },
                ),

                _choiceSection(
                  title: '4. Access Road Condition',
                  selected: accessRoad,
                  options: const ['Good', 'Moderate', 'Poor'],
                  onChanged: (value) {
                    setState(() => accessRoad = value);
                  },
                ),

                _choiceSection(
                  title: '5. Safety Check',
                  selected: safetyCheck,
                  options: const ['Pass', 'Needs Attention', 'Fail'],
                  onChanged: (value) {
                    setState(() => safetyCheck = value);
                  },
                ),
              ],
            ),
          ),

          AppCard(
            color: DriverColors.paleGreen,
            border: Border.all(color: DriverColors.lightGreen, width: 1.4),
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 105,
                      height: 105,
                      child: CircularProgressIndicator(
                        value: score / 100,
                        strokeWidth: 11,
                        backgroundColor: DriverColors.lightGreen,
                        color: _scoreColor(score),
                      ),
                    ),
                    Text(
                      '$score%',
                      style: TextStyle(
                        color: _scoreColor(score),
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 22),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: 'Evaluation Score\n',
                          style: TextStyle(
                            color: DriverColors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: '$score%\n',
                          style: TextStyle(
                            color: _scoreColor(score),
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        TextSpan(
                          text: _scoreLabel(score),
                          style: TextStyle(
                            color: _scoreColor(score),
                            fontWeight: FontWeight.w900,
                          ),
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
                  'Driver Remarks',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    color: DriverColors.green,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: remarksController,
                  maxLines: 5,
                  maxLength: 250,
                  decoration: InputDecoration(
                    hintText: 'Add remarks about the pickup condition...',
                    filled: true,
                    fillColor: DriverColors.lightGrey,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                ),
              ],
            ),
          ),

          AppCard(
            child: Row(
              children: [
                _miniSummary(
                  icon: Icons.water_drop,
                  label: 'Moisture',
                  value: moistureLevel,
                ),
                _miniSummary(
                  icon: Icons.cleaning_services,
                  label: 'Contamination',
                  value: contamination,
                ),
                _miniSummary(
                  icon: Icons.security,
                  label: 'Safety',
                  value: safetyCheck,
                ),
              ],
            ),
          ),

          PrimaryBtn(
            text: 'SUBMIT EVALUATION',
            icon: Icons.send,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Evaluation submitted successfully.'),
                  backgroundColor: DriverColors.green,
                ),
              );

              Navigator.pop(context);
            },
          ),

          const SizedBox(height: 10),

          OutlineBtn(
            text: 'SAVE DRAFT',
            icon: Icons.save,
            color: DriverColors.grey,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Evaluation draft saved.')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _choiceSection({
    required String title,
    required String selected,
    required List<String> options,
    required ValueChanged<String> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (int i = 0; i < options.length; i++) ...[
                Expanded(
                  child: _choiceChip(
                    text: options[i],
                    selected: selected == options[i],
                    onTap: () => onChanged(options[i]),
                  ),
                ),
                if (i != options.length - 1) const SizedBox(width: 8),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _choiceChip({
    required String text,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: selected ? DriverColors.green : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? DriverColors.green : Colors.grey.shade300,
            width: 1.3,
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  Widget _miniSummary({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: DriverColors.lightGreen,
            child: Icon(icon, color: DriverColors.green),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: DriverColors.grey,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Color _scoreColor(int value) {
    if (value >= 75) return DriverColors.green;
    if (value >= 50) return DriverColors.orange;
    return DriverColors.red;
  }

  String _scoreLabel(int value) {
    if (value >= 75) return 'Good condition';
    if (value >= 50) return 'Needs attention';
    return 'Poor condition';
  }
}
