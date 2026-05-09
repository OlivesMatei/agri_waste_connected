import 'package:flutter/material.dart';

import 'driver_page/driver_home_screen.dart';
import 'driver_page/driver_route_screen.dart';
import 'driver_page/arrival_screen.dart';
import 'driver_page/weigh_in_screen.dart';
import 'driver_page/quality_check_screen.dart';
import 'driver_page/payment_confirmation_screen.dart';
import 'driver_page/payment_confirm_screen.dart';
import 'driver_page/offline_mode_screen.dart';
import 'driver_page/routine_evaluation_screen.dart';


void main() {
  runApp(const AgriWasteDriverApp());
}

class AgriWasteDriverApp extends StatelessWidget {
  const AgriWasteDriverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agri-Waste Connect Driver',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF2F4F6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A7A4A),
          primary: const Color(0xFF1A7A4A),
        ),
      ),
      initialRoute: '/driver-home',
      routes: {
        '/driver-home': (context) => const DriverHomeScreen(),
        '/driver-route': (context) => const DriverRouteScreen(),
        '/arrival': (context) => const ArrivalScreen(),
        '/weigh-in': (context) => const WeighInScreen(),
        '/quality-check': (context) => const QualityCheckScreen(),
        '/payment-confirmation': (context) =>
            const PaymentConfirmationScreen(),
        '/payment-confirm': (context) => const PaymentConfirmScreen(),
        '/offline-mode': (context) => const OfflineModeScreen(),
        '/routine-evaluation': (context) => const RoutineEvaluationScreen(),
        '/reject-load': (context) => const RejectLoadScreen(),
      },
    );
  }
}