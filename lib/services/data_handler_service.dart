import 'package:flutter/foundation.dart';

class DataHandlerService extends ChangeNotifier {
  static final DataHandlerService instance = DataHandlerService._();
  DataHandlerService._();

  static const double defaultTargetPercent = 0.8;

  int _goodPostureSeconds = 0;
  int _totalTrackedSeconds = 0;
  double? _debugProgressOverride;

  double _holdSpineTarget = defaultTargetPercent;

  double get holdSpineProgress {
    if (kDebugMode && _debugProgressOverride != null) {
      return _debugProgressOverride!;
    }

    if (_totalTrackedSeconds == 0) return 0.0;
    return (_goodPostureSeconds / _totalTrackedSeconds);
  }

  double get holdSpineTarget => _holdSpineTarget;

  void addTrackingTime({required bool isPostureGood, int seconds = 1}) {
    _totalTrackedSeconds += seconds;
    if (isPostureGood) {
      _goodPostureSeconds += seconds;
    }
    notifyListeners();
  }

  void updateTarget(double newTarget) {
    _holdSpineTarget = newTarget.clamp(0.0, 1.0);
    notifyListeners();
  }

  void setDebugProgressOverride(double? value) {
    if (!kDebugMode) return;
    _debugProgressOverride = value?.clamp(0.0, 1.0);
    notifyListeners();
  }
}
