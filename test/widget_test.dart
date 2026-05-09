import 'package:flutter_test/flutter_test.dart';
import 'package:agri_waste_connected_app/main.dart';

void main() {
  testWidgets('Agri-Waste Driver app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const AgriWasteDriverApp());

    expect(find.text('Driver Login'), findsOneWidget);
  });
}