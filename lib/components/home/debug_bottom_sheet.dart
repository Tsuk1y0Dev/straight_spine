import 'package:flutter/material.dart';
import 'package:straight_spine/services/bluetooth_service.dart';
import 'package:straight_spine/services/posture_service.dart';

class DebugBottomSheet extends StatelessWidget {
  const DebugBottomSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A2A32),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const DebugBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final btService = BluetoothService.instance;
    final posture = PostureService.instance;

    return ListenableBuilder(
      listenable: Listenable.merge([btService, posture]),
      builder: (context, _) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Debug Panel',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  "Bluetooth connected",
                  style: TextStyle(color: Colors.white),
                ),
                value: btService.debugForceConnected,
                onChanged: (val) => btService.setDebugConnected(val),
              ),
              const Divider(color: Colors.white70),
              const SizedBox(height: 8),

              Text(
                'Лопатки (Thoracic): ${posture.rawThoracic.toStringAsFixed(1)}°',
                style: const TextStyle(color: Colors.white70),
              ),
              Slider(
                min: -45,
                max: 45,
                value: posture.rawThoracic,
                onChanged: (val) => posture.updateAngles(
                  lumbar: posture.rawLumbar,
                  thoracic: val,
                ),
              ),

              Text(
                'Поясница (Lumbar): ${posture.rawLumbar.toStringAsFixed(1)}',
                style: const TextStyle(color: Colors.white70),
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

              const SizedBox(height: 8),
              Column(
                children: [
                  Text(
                    'Изгиб: ${posture.spineBend.toStringAsFixed(1)}deg',
                    style: const TextStyle(color: Colors.amber, fontSize: 13),
                  ),
                  Text(
                    'Уровень опасности: ${posture.dangerScore.toInt()}%',
                    style: const TextStyle(color: Colors.amber, fontSize: 13),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
