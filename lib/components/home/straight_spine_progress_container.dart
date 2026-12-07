import 'package:flutter/material.dart';
import 'package:straight_spine/services/data_handler_service.dart';

class StraightSpineProgressContainer extends StatelessWidget {
  const StraightSpineProgressContainer({super.key});

  @override
  Widget build(BuildContext context) {
    // Color getProgressColor(value) {
    //   if (value >= holdSpineTarget) {
    //     return Color(0xFF49D9A1);
    //   } else if (value >= holdSpineTarget / 2) {
    //     return Color(0xFFDEB845);
    //   } else {
    //     return Color(0xFFD9495B);
    //   }
    // }

    Color getProgressColor(double value) {
      if (value < 0.5) {
        return Color.lerp(Color(0xFFD9495B), Color(0xFFDEB845), value * 2)!;
      } else {
        return Color.lerp(
          Color(0xFFDEB845),
          Color(0xFF49D9A1),
          (value - 0.5) * 2,
        )!;
      }
    }

    final theme = Theme.of(context);
    final service = DataHandlerService.instance;

    return ListenableBuilder(
      listenable: service,
      builder: (context, child) {
        return Container(
          width: 354,
          height: 154,
          decoration: BoxDecoration(
            color: Color(0xFF1A2A32),
            borderRadius: BorderRadius.circular(16),
          ),

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Column(
              spacing: 10,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 8,
                  children: [
                    Text(
                      'Прогресс за сегодня',
                      style: TextStyle(
                        color: theme.colorScheme.onSurface,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    Text(
                      'Цель: 80%',
                      style: TextStyle(color: Color(0xFF9BAFB8), fontSize: 11),
                    ),
                  ],
                ),

                Row(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    Text(
                      '${(service.holdSpineProgress * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 29,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      'Времени без отклонений',
                      style: TextStyle(
                        color: Color(0xFF9BAFB8),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    LinearProgressIndicator(
                      value: service.holdSpineProgress,
                      borderRadius: BorderRadiusGeometry.circular(99),
                      minHeight: 6,
                      // color: Color(0xFFE8EFEA),
                      color: getProgressColor(service.holdSpineProgress),
                      backgroundColor: Color(0xFF173D34),
                    ),
                    Align(
                      alignment: Alignment(service.holdSpineTarget * 2 - 1, 0),
                      child: Container(
                        width: 3,
                        height: 9,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.onSurface,
                          borderRadius: BorderRadiusGeometry.circular(2),
                        ),
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'До цели 6%',
                    style: TextStyle(color: Color(0xFF9BAFB8), fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
