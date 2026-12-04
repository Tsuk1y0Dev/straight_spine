import 'package:flutter/material.dart';
import 'package:straight_spine/components/home/rive_spine_model.dart';
import 'package:straight_spine/services/bluetooth_service.dart';
import 'package:straight_spine/services/posture_service.dart';

class SpineStatusContainer extends StatelessWidget {
  const SpineStatusContainer({super.key});

  String getFormattedAngle(double angle) {
    return '${angle.toStringAsFixed(1)}\u00B0';
  }

  String _getStatusText(PostureStatus status) {
    return switch (status) {
      PostureStatus.good => "Осанка в норме",
      PostureStatus.warning => "Небольшая сутулость",
      PostureStatus.crit => "Сильная сутулость",
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsetsGeometry.all(18),
      width: 354,
      height: 410,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListenableBuilder(
        listenable: Listenable.merge([
          BluetoothService.instance,
          PostureService.instance,
        ]),
        child: const SizedBox(
          width: 180,
          height: 232,
          child: RiveSpineModel(),
        ),
        builder: (context, riveChild) {
          if (!BluetoothService.instance.isConnected) {
            return const Center(child: Text("Устройство не подключено"));
          }

          final service = PostureService.instance;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onInverseSurface,
                    borderRadius: BorderRadiusGeometry.circular(99),
                  ),
                  child: Text(
                    _getStatusText(service.status),
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              riveChild!,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 6,
                children: [
                  Text(
                    getFormattedAngle(service.spineBend),
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    'среднее отклонение',
                    style: TextStyle(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  fixedSize: const Size(318, 44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  PostureService.instance.calibrate();
                },
                label: Text(
                  "Калибровка",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.surface,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                icon: Icon(
                  Icons.sync,
                  color: theme.colorScheme.surface,
                  size: 20,
                  weight: 1.7,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

