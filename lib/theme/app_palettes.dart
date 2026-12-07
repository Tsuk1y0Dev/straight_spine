import 'package:flutter/material.dart';

class AppPalette {
  final String name;
  final Color primary;
  final Color surface;
  final Color surfaceContainer;
  final Color onSurface;
  final Color onSurfaceVariant;
  final Color onInverseSurface;
  final Brightness brightness;
  final Color seedColor;
  final Color outlineVariant;

  const AppPalette({
    required this.seedColor,
    required this.name,
    required this.primary,
    required this.surface,
    required this.surfaceContainer,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.onInverseSurface,
    required this.brightness,
    required this.outlineVariant,
  });
}

class AppPalettes {
  static const normal = AppPalette(
    name: "Normal",
    seedColor: Color(0xFF49D9A1),
    primary: Color(0xFF49D9A1),
    surface: Color(0xFF101C23),
    surfaceContainer: Color(0xFF1A2A32),
    onSurface: Colors.white,
    onInverseSurface: Color(0xFF173D34),
    onSurfaceVariant: Color(0xFF9BAFB8),
    brightness: Brightness.dark,
    outlineVariant: Color(0xFFE8EFEA),
  );

  static const warning = AppPalette(
    name: "Warning",
    seedColor: Color(0xFFDEB845),
    primary: Color(0xFFDEB845),
    surface: Color(0xFF231D10),
    surfaceContainer: Color(0xFF322A1A),
    onSurface: Colors.white,
    onInverseSurface: Color(0xFF3D3317),
    onSurfaceVariant: Color(0xFFB8B19B),
    brightness: Brightness.dark,
    outlineVariant: Color(0xFFE8EFEA),
  );

  static const critic = AppPalette(
    name: "Critic",
    seedColor: Color(0xFFD9495B),
    primary: Color(0xFFD9495B),
    surface: Color(0xFF231013),
    surfaceContainer: Color(0xFF321A1E),
    onSurface: Colors.white,
    onInverseSurface: Color(0xFF3D171D),
    onSurfaceVariant: Color(0xFFB89BA0),
    brightness: Brightness.dark,
    outlineVariant: Color(0xFFE8EFEA),
  );

  //   name: "Normal",
  //   seedColor: Color(0xFF49D9A1),
  //   primary: Color(0xFF49D9A1),
  //   surface: Color(0xFF101C23),
  //   surfaceContainer: Color(0xFF1A2A32),
  //   onSurface: Colors.white,
  //   onInverseSurface: Color(0xFF173D34),
  //   onSurfaceVariant: Color(0xFF9BAFB8),
  //   brightness: Brightness.dark,
  // );
  //
  // static const warning = AppPalette(
  //   name: "Warning",
  //   seedColor: Color(0xFFDEB845),
  //   primary: Color(0xFFDEB845),
  //   surface: Color(0xFF101C23),
  //   surfaceContainer: Color(0xFF1A2A32),
  //   onSurface: Colors.white,
  //   onInverseSurface: Color(0xFF173D34),
  //   onSurfaceVariant: Color(0xFF9BAFB8),
  //   brightness: Brightness.dark,
  // );
  // static const critic = AppPalette(
  //   name: "Critic",
  //   seedColor: Color(0xFF49D9A1),
  //   primary: Color(0xFF49D9A1),
  //   surface: Color(0xFF101C23),
  //   surfaceContainer: Color(0xFF1A2A32),
  //   onSurface: Colors.white,
  //   onInverseSurface: Color(0xFF173D34),
  //   onSurfaceVariant: Color(0xFF9BAFB8),
  //   brightness: Brightness.dark,
  // );
}
