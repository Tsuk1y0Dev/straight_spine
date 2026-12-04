import 'package:flutter/material.dart';

enum PostureStatus { good, warning, crit }

class PostureService extends ChangeNotifier {
  static final PostureService instance = PostureService._();
  PostureService._();

  // Raw
  double _rawLumbar = 0.0;
  double _rawThoracic = 0.0;

  // For calibrating
  double _baselineDiff = 0.0;
  bool _isCalibrated = false;

  // Calculated data
  double _dangerScore = 0.0;
  PostureStatus _status = PostureStatus.good;

  bool get isCalibrated => _isCalibrated;

  double get rawLumbar => _rawLumbar;
  double get rawThoracic => _rawThoracic;

  double get currentDiff => _rawThoracic - _rawLumbar;

  double get spineBend => (currentDiff - _baselineDiff).abs();
  double get dangerScore => _dangerScore;

  PostureStatus get status => _status;

  static const double _safeBend = 7.0;
  static const double _maxDangerBend = 30.0;

  void updateAngles({required double lumbar, required double thoracic}) {
    _rawLumbar = lumbar;
    _rawThoracic = thoracic;

    if (!_isCalibrated) {
      calibrate();
      return;
    }

    _recalculate();
  }

  void calibrate() {
    _baselineDiff = currentDiff;
    _isCalibrated = true;
    _recalculate();
  }

  void _recalculate() {
    final delta = spineBend;

    double targetScore;
    if (delta <= _safeBend) {
      targetScore = 0.0;
    } else {
      final normalized = (delta - _safeBend) / (_maxDangerBend - _safeBend);
      targetScore = (normalized * 100.0).clamp(0.0, 100.0);
    }

    _dangerScore = _dangerScore * 0.7 + targetScore * 0.3;

    if (_dangerScore < 0.5) _dangerScore = 0.0;

    if (_dangerScore < 30) {
      _status = PostureStatus.good;
    } else if (_dangerScore < 70) {
      _status = PostureStatus.warning;
    } else {
      _status = PostureStatus.crit;
    }

	

    notifyListeners();
  }
}
