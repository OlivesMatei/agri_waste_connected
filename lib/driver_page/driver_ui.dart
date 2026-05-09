import 'package:flutter/material.dart';

class DriverColors {
  static const green = Color(0xFF1A7A4A);
  static const darkGreen = Color(0xFF0E5E36);
  static const lightGreen = Color(0xFFD6EEE0);
  static const paleGreen = Color(0xFFF3FBF6);

  static const orange = Color(0xFFD46B08);
  static const lightOrange = Color(0xFFFDE8CC);

  static const red = Color(0xFFC0392B);
  static const lightRedSafe = Color(0xFFFADBD8);

  static const grey = Color(0xFF4A4A4A);
  static const lightGrey = Color(0xFFF2F4F6);
  static const white = Color(0xFFFFFFFF);
}

class DriverPage extends StatelessWidget {
  final String title;
  final Widget child;

  // Supports both old and new screens
  final int selectedIndex;
  final bool showBack;
  final bool showNav;

  const DriverPage({
    super.key,
    required this.title,
    required this.child,
    this.selectedIndex = 0,
    this.showBack = false,
    this.showNav = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DriverColors.lightGrey,
      appBar: AppBar(
        toolbarHeight: 64,
        elevation: 0,
        backgroundColor: DriverColors.green,
        foregroundColor: Colors.white,
        leading: showBack
            ? IconButton(
                icon: const Icon(Icons.arrow_back, size: 28),
                onPressed: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  }
                },
              )
            : IconButton(
                icon: const Icon(Icons.menu, size: 30),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Menu will be connected later')),
                  );
                },
              ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 22,
          ),
        ),
        actions: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                icon: const Icon(Icons.notifications, size: 28),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No notification event yet')),
                  );
                },
              ),
              Positioned(
                right: 8,
                top: 9,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(child: child),
      bottomNavigationBar: showNav
          ? NavigationBar(
              selectedIndex: selectedIndex,
              height: 72,
              indicatorColor: DriverColors.lightGreen,
              backgroundColor: const Color(0xFFEAF1EA),
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              onDestinationSelected: (index) {
                if (index == selectedIndex) return;

                if (index == 0) {
                  Navigator.pushNamed(context, '/driver-home');
                } else if (index == 1) {
                  Navigator.pushNamed(context, '/driver-route');
                } else if (index == 2) {
                  Navigator.pushNamed(context, '/arrival');
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profile screen will be connected later')),
                  );
                }
              },
              destinations: const [
                NavigationDestination(
                  selectedIcon: Icon(Icons.home, color: DriverColors.green),
                  icon: Icon(Icons.home_outlined),
                  label: 'Home',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.route, color: DriverColors.green),
                  icon: Icon(Icons.route_outlined),
                  label: 'Route',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.assignment, color: DriverColors.green),
                  icon: Icon(Icons.assignment_outlined),
                  label: 'Tasks',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.person, color: DriverColors.green),
                  icon: Icon(Icons.person_outline),
                  label: 'Profile',
                ),
              ],
            )
          : null,
    );
  }
}

class AppCard extends StatelessWidget {
  final Widget child;
  final Color color;
  final EdgeInsetsGeometry padding;
  final Border? border;

  const AppCard({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.padding = const EdgeInsets.all(16),
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
        border: border,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.075),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: child,
    );
  }
}

class PrimaryBtn extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback? onPressed;

  const PrimaryBtn({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 58,
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: DriverColors.green,
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.grey.shade400,
          disabledForegroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 15,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

class OutlineBtn extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final VoidCallback? onPressed;

  const OutlineBtn({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
    this.color = DriverColors.green,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class StatusPill extends StatelessWidget {
  final String text;
  final Color textColor;
  final Color bgColor;
  final IconData icon;

  const StatusPill({
    super.key,
    required this.text,
    required this.textColor,
    required this.bgColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: textColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyContainerBox extends StatelessWidget {
  final String title;
  final String message;
  final IconData icon;
  final double height;

  const EmptyContainerBox({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.event_busy,
    this.height = 120,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: DriverColors.lightGrey,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: DriverColors.green, size: 36),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: DriverColors.grey,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

// Old screen compatibility.
// Some of your older screens still use EmptyImageBox(text: ...).
class EmptyImageBox extends StatelessWidget {
  final String text;
  final double height;

  const EmptyImageBox({
    super.key,
    required this.text,
    this.height = 140,
  });

  @override
  Widget build(BuildContext context) {
    return EmptyContainerBox(
      title: 'No event image',
      message: text,
      icon: Icons.image_outlined,
      height: height,
    );
  }
}
