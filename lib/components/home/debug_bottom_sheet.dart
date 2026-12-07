import 'package:flutter/material.dart';
import 'package:straight_spine/services/bluetooth_service.dart';
import 'package:straight_spine/services/data_handler_service.dart';
import 'package:straight_spine/services/posture_service.dart';

class FloatingDebugPanel extends StatefulWidget {
  final VoidCallback onClose;

  const FloatingDebugPanel({super.key, required this.onClose});

  static OverlayEntry? _entry;

  static void toggle(BuildContext context) {
    if (_entry != null) {
      hide();
      return;
    }

    _entry = OverlayEntry(
      builder: (_) => FloatingDebugPanel(onClose: hide),
    );
    Overlay.of(context).insert(_entry!);
  }

  static void hide() {
    _entry?.remove();
    _entry = null;
  }

  @override
  State<FloatingDebugPanel> createState() => _FloatingDebugPanelState();
}

class _FloatingDebugPanelState extends State<FloatingDebugPanel> {
  Offset _position = const Offset(20, 100);
  bool _isMinimized = false;

  @override
  Widget build(BuildContext context) {
    final btService = BluetoothService.instance;
    final posture = PostureService.instance;
    final dataHandler = DataHandlerService.instance;
    final screenSize = MediaQuery.of(context).size;

    return Positioned(
      left: _position.dx,
      top: _position.dy,
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: _isMinimized ? 150 : 300,
          decoration: BoxDecoration(
            color: const Color(0xFF1A2A32).withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white24),
            boxShadow: const [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 12,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    _position = Offset(
                      (_position.dx + details.delta.dx)
                          .clamp(0.0, screenSize.width - (_isMinimized ? 150 : 300)),
                      (_position.dy + details.delta.dy)
                          .clamp(0.0, screenSize.height - 60),
                    );
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: const BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.drag_indicator, color: Colors.white54, size: 18),
                      const SizedBox(width: 4),
                      const Expanded(
                        child: Text(
                          'Debug',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () => setState(() => _isMinimized = !_isMinimized),
                        child: Icon(
                          _isMinimized ? Icons.open_in_full : Icons.minimize,
                          color: Colors.white70,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: widget.onClose,
                        child: const Icon(Icons.close, color: Colors.redAccent, size: 18),
                      ),
                    ],
                  ),
                ),
              ),

              if (!_isMinimized)
                ListenableBuilder(
                  listenable: Listenable.merge([btService, posture, dataHandler]),
                  builder: (context, _) {
                    return Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SwitchListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              "Bluetooth connected",
                              style: TextStyle(color: Colors.white, fontSize: 13),
                            ),
                            value: btService.debugForceConnected,
                            onChanged: (val) => btService.setDebugConnected(val),
                          ),
                          const Divider(color: Colors.white24, height: 12),

                          Text(
                            'Лопатки (Thoracic): ${posture.rawThoracic.toStringAsFixed(1)}°',
                            style: const TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 2,
                              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
                            ),
                            child: Column(
                              children: [
                                Slider(
                                  min: -45,
                                  max: 45,
                                  value: posture.rawThoracic,
                                  onChanged: (val) => posture.updateAngles(
                                    lumbar: posture.rawLumbar,
                                    thoracic: val,
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Поясница (Lumbar): ${posture.rawLumbar.toStringAsFixed(1)}°',
                                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                                  ),
                                ),
                                Slider(
                                  min: -45,
                                  max: 45,
                                  value: posture.rawLumbar,
                                  onChanged: (val) => posture.updateAngles(
                                    lumbar: val,
                                    thoracic: posture.rawThoracic,
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'Прогресс: ${(dataHandler.holdSpineProgress * 100).toInt()}%',
                                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                                  ),
                                ),
                                Slider(
                                  min: 0.0,
                                  max: 1.0,
                                  value: dataHandler.holdSpineProgress,
                                  onChanged: (val) => dataHandler.setDebugProgressOverride(val),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Изгиб: ${posture.spineBend.toStringAsFixed(1)}°',
                                style: const TextStyle(color: Colors.amber, fontSize: 12),
                              ),
                              Text(
                                'Опасность: ${posture.dangerScore.toInt()}%',
                                style: const TextStyle(color: Colors.amber, fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

