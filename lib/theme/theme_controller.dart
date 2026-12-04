import 'package:flutter/material.dart';
import 'package:straight_spine/services/posture_service.dart';
import 'package:straight_spine/theme/app_palettes.dart';

class ThemeController extends ChangeNotifier {
  AppPalette _currentPalette = AppPalettes.normal;
  PostureStatus? _lasStatus;

  AppPalette get currentPalette => _currentPalette;

  ThemeController() {
    PostureService.instance.addListener(_syncWithPosture);
  }

  void _syncWithPosture() {
    final newStatus = PostureService.instance.status;

    if (newStatus == _lasStatus) return;
    _lasStatus = newStatus;

    switch (newStatus) {
      case PostureStatus.good:
        _currentPalette = AppPalettes.normal;
        break;
      case PostureStatus.warning:
        _currentPalette = AppPalettes.warning;
        break;
      case PostureStatus.crit:
        _currentPalette = AppPalettes.critic;
        break;
    }
	notifyListeners();
  }

  ThemeData get currentTheme {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: _currentPalette.seedColor)
          .copyWith(
            primary: _currentPalette.primary,
            surface: _currentPalette.surface,
            surfaceContainer: _currentPalette.surfaceContainer,
            onSurface: _currentPalette.onSurface,
            onInverseSurface: _currentPalette.onInverseSurface,
            onSurfaceVariant: _currentPalette.onSurfaceVariant,
            brightness: _currentPalette.brightness,
          ),
    );
  }

  void setPalette(AppPalette newPalette) {
    if (_currentPalette == newPalette) return;
    _currentPalette = newPalette;
    notifyListeners();
  }
}
