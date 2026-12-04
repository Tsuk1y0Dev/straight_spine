import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:straight_spine/components/home/bluetooth_status_container.dart';
import 'package:straight_spine/components/home/debug_bottom_sheet.dart';
import 'package:straight_spine/components/home/spine_status_container.dart';
import 'package:straight_spine/components/home/straight_spine_progress_container.dart';
import 'package:straight_spine/services/bluetooth_service.dart';
import 'package:straight_spine/theme/app_palettes.dart';
import 'package:straight_spine/theme/theme_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double holdSpineProgress = 0.74;
  double holdSpineTarget = 0.8;
  String? selectedDevice;
  int status = 0;
  int count = 0;
  final ThemeController _themeController = ThemeController();

  void changeTheme(int themeCode) {
    switch (themeCode) {
      case 0:
        setState(() {
          _themeController.setPalette(AppPalettes.normal);
        });
      case 1:
        setState(() {
          _themeController.setPalette(AppPalettes.warning);
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _themeController,
      builder: (context, child) {
        final palette = _themeController.currentPalette;
        return MaterialApp(
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: palette.brightness,
            colorScheme: ColorScheme.fromSeed(
              seedColor: palette.seedColor,
              primary: palette.primary,
              brightness: Brightness.dark,
              surface: palette.surface,
              surfaceContainer: palette.surfaceContainer,
              onSurface: palette.onSurface,
              onSurfaceVariant: palette.onSurfaceVariant,
              onInverseSurface: palette.onInverseSurface,
            ),
          ),
          themeMode: ThemeMode.dark,
          home: Builder(
            builder: (context) {
              return Scaffold(
                backgroundColor: const Color(0xFF101C23),
                appBar: AppBar(
                  scrolledUnderElevation: 0,
                  titleSpacing: 30.0,
                  actionsPadding: const EdgeInsets.symmetric(horizontal: 30),
                  backgroundColor: const Color(0xFF101C23),
                  title: Text("AppName", style: GoogleFonts.getFont('Inter')),
                  titleTextStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 27.0,
                    fontWeight: FontWeight.w600,
                  ),
                  actions: <Widget>[
                    if (kDebugMode)
                      IconButton(
                        tooltip: 'Debug menu',
                        icon: const Icon(Icons.bug_report, color: Colors.amber),
                        onPressed: () => DebugBottomSheet.show(context),
                      ),
                    IconButton(
                      style: IconButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        backgroundColor: WidgetStateColor.resolveWith((
                          Set<WidgetState> states,
                        ) {
                          if (states.contains(WidgetState.pressed)) {
                            return const Color(0x771A2A32);
                          }
                          return Theme.of(context).colorScheme.surfaceContainer;
                        }),
                      ),
                      iconSize: 22,
                      onPressed: () {},
                      icon: SvgPicture.asset(
                        'assets/icons/settings_icon.svg',
                        width: 22,
                        height: 22,
                        colorFilter: const ColorFilter.mode(
                          Color(0xFF9BAFB8),
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
                body: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: SingleChildScrollView(
                    child: Column(
                      spacing: 16,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ListenableBuilder(
                          listenable: BluetoothService.instance,
                          builder: (context, child) {
                            final bt = BluetoothService.instance;
                            return BluetoothStatusContainer(
                              firstSensorBatteryLevel: 92.375,
                              secondSensorBatteryLevel: 86.1010,
                              isConnected: bt.isConnected,
                              isConnecting: bt.isConnecting,
                              devices: bt.devices,
                              onDeviceSelected: (device) => bt.connect(device),
                              onDisconnect: bt.disconnect,
                            );
                          },
                        ),
                        const SpineStatusContainer(),
                        StraightSpineProgressContainer(
                          holdSpineProgress: holdSpineProgress,
                          holdSpineTarget: holdSpineTarget,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

