import 'package:flutter/material.dart';
import 'package:straight_spine/services/bluetooth_service.dart';
import 'package:straight_spine/services/permissions_service.dart';

import 'screens/home_screen.dart';
import 'screens/insights_screen.dart';

class AppNavigator extends StatefulWidget {
  const AppNavigator({super.key});

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {
  int currentPageIndex = 0;
  late final BluetoothService _btService;

  @override
  void initState() {
    super.initState();
    _btService = BluetoothService(PermissionsService());
    _btService.init();
  }

  @override
  void dispose() {
    super.dispose();
  }

  late final List<Widget> _screens = [
    HomeScreen(),
    InsightsScreen(btService: _btService),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentPageIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        labelPadding: EdgeInsets.zero,
        height: 60,
        labelTextStyle: WidgetStateProperty.resolveWith((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              color: Color(0xFFE8EFEA),
              fontWeight: FontWeight.bold,
            );
          }
          return const TextStyle(color: Color(0xFF9BAFB8));
        }),
        backgroundColor: Color(0xFF101C23),
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        indicatorColor: Color(0xFF101C23),
        selectedIndex: currentPageIndex,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.home, color: Color(0xFFE8EFEA)),
            icon: Icon(Icons.home_outlined, color: Color(0xFF9BAFB8)),
            label: 'Главная',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.insights, color: Color(0xFFE8EFEA)),
            icon: Icon(Icons.insights_outlined, color: Color(0xFF9BAFB8)),
            label: 'Статистика',
          ),
        ],
      ),
    );
  }
}
