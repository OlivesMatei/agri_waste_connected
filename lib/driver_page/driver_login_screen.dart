import 'package:flutter/material.dart';
import 'driver_ui.dart';

class DriverLoginScreen extends StatelessWidget {
  const DriverLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DriverPage(
      title: 'Driver Login',
      showNav: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Icon(Icons.local_shipping, size: 90, color: DriverColors.green),
            const SizedBox(height: 12),
            const Text('DRIVER PORTAL', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: DriverColors.green)),
            const SizedBox(height: 8),
            const Text('Sign in to access your assigned routes'),
            const SizedBox(height: 30),
            const TextField(decoration: InputDecoration(labelText: 'Employee ID', border: OutlineInputBorder())),
            const SizedBox(height: 14),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
            const SizedBox(height: 20),
            PrimaryBtn(
              text: 'LOGIN',
              icon: Icons.login,
              onPressed: () => Navigator.pushReplacementNamed(context, '/driver-home'),
            ),
            const SizedBox(height: 20),
            const Text('Trouble logging in? Call Dispatch: 0800-123-456'),
          ],
        ),
      ),
    );
  }
}
