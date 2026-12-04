import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_classic_bluetooth/flutter_classic_bluetooth.dart';
import 'package:straight_spine/services/permissions_service.dart';
import 'package:straight_spine/services/posture_service.dart';

class BluetoothService extends ChangeNotifier {
  static late BluetoothService instance;
  final _btc = FlutterClassicBluetooth();
  final PermissionsService _permissionsService;
  bool _debugForceConnected = false;
  bool get debugForceConnected => _debugForceConnected;

  BluetoothService(this._permissionsService) {
    instance = this;
  }

  List<BtcDevice> _devices = [];
  BtcConnection? _conn;
  StreamSubscription? _sub;
  bool _isConnecting = false;

  final _incomingDataController = StreamController<String>.broadcast();

  List<BtcDevice> get devices => _devices;
  bool get isConnected => (kDebugMode && _debugForceConnected) || _conn != null;
  bool get isConnecting => _isConnecting;
  Stream<String> get incomingLines => _incomingDataController.stream;

  void setDebugConnected(bool value) {
    if (!kDebugMode) return;
    _debugForceConnected = value;
    notifyListeners();
  }

  Future<void> init() async {
    final granted = await _permissionsService.requestBluetoothPermissions();
    if (granted) {
      await loadPairedDevices();
    }
  }

  Future<void> loadPairedDevices() async {
    if (await _btc.isEnabled()) {
      _devices = await _btc.getPairedDevices();
      notifyListeners();
    }
  }

  Future<bool> connect(BtcDevice device) async {
    try {
      if (Platform.isAndroid) {
        await disconnect();
        _isConnecting = true;
        notifyListeners();

        _conn = await _btc.connect(address: device.address);

        _sub = _conn?.input
            .map((Uint8List data) => data.toList())
            .transform(utf8.decoder)
            .transform(const LineSplitter())
            .listen(
              (String line) {
                _incomingDataController.add(line);
                _parseAndForwardToPosture(line);
              },
              onError: (e) => _incomingDataController.addError(e),
              onDone: disconnect,
            );
        _isConnecting = false;
        notifyListeners();
        return true;
      } else {
        return true;
      }
    } catch (e) {
      _isConnecting = false;
      _conn = null;
      notifyListeners();
      return false;
    }
  }

  void _parseAndForwardToPosture(String line) {
    try {
      final parts = line.trim().split(';');
      if (parts.length >= 2) {
        final lumbar = double.parse(parts[0]);
        final thoracic = double.parse(parts[1]);
        PostureService.instance.updateAngles(
          lumbar: lumbar,
          thoracic: thoracic,
        );
      }
    } catch (e) {
      debugPrint('Ошибка парсинга: "$line": $e');
    }
  }

  Future<void> send(String message) async {
    if (_conn == null) return;
    _conn!.output.add(utf8.encode('$message\n'));
  }

  Future<void> disconnect() async {
    await _sub?.cancel();
    _sub = null;
    await _conn?.close();
    _conn = null;
    notifyListeners();
  }

  @override
  void dispose() {
    disconnect();
    _incomingDataController.close();
    super.dispose();
  }
}
