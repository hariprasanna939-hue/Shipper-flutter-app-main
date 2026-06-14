import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/chat_booking_screen.dart';
import 'screens/booking_recommendation_screen.dart';
import 'screens/live_tracking_screen.dart';
import 'screens/driver_dashboard_screen.dart';
import 'screens/warehouse_dashboard_screen.dart';
import 'screens/operations_timeline_screen.dart';
import 'screens/delivery_completion_screen.dart';

void main() {
  runApp(const RailSyncApp());
}

class RailSyncApp extends StatelessWidget {
  const RailSyncApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RailSync AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: Colors.grey[200],
          body: Center(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Container(
                  width: constraints.maxWidth > 450 ? 450 : constraints.maxWidth,
                  height: constraints.maxHeight,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: child ?? const SizedBox.shrink(),
                );
              },
            ),
          ),
        );
      },
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const ChatBookingScreen(),
    const BookingRecommendationScreen(),
    const LiveTrackingScreen(),
    const DriverDashboardScreen(),
    const WarehouseDashboardScreen(),
    const OperationsTimelineScreen(),
    const DeliveryCompletionScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.subTextColor,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.recommend), label: 'Match'),
          BottomNavigationBarItem(icon: Icon(Icons.location_on_outlined), label: 'Track'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Driver'),
          BottomNavigationBarItem(icon: Icon(Icons.warehouse_outlined), label: 'Warehouse'),
          BottomNavigationBarItem(icon: Icon(Icons.timeline), label: 'Timeline'),
          BottomNavigationBarItem(icon: Icon(Icons.check_circle_outline), label: 'Done'),
        ],
      ),
    );
  }
}
