import "package:flutter/material.dart";
import "package:flutter_svg/flutter_svg.dart";

// TODO: remove theming from this element

abstract final class BatteryIcons {
  static const basePath = "assets/icons";

  static const low = "$basePath/battery_low.svg";
  static const bat_20 = "$basePath/battery_20.svg";
  static const bat_40 = "$basePath/battery_40.svg";
  static const bat_60 = "$basePath/battery_60.svg";
  static const bat_80 = "$basePath/battery_80.svg";
  static const full = "$basePath/battery_full.svg";
}

class ConnectedBluetoothView extends StatelessWidget {
  final double firstSensorBatteryLevel;
  final double secondSensorBatteryLevel;

  const ConnectedBluetoothView({
    super.key,
    required this.firstSensorBatteryLevel,
    required this.secondSensorBatteryLevel,
  });

  @override
  Widget build(BuildContext context) {
    String getFormattedBatteryLevel(double batteryLevel) {
      return '${batteryLevel.toStringAsFixed(0)}%';
    }

    SvgPicture getBatteryIcon(double batteryLevel) {
      switch (batteryLevel) {
        case >= 90:
          return SvgPicture.asset(BatteryIcons.full);
        case >= 80:
          return SvgPicture.asset(BatteryIcons.bat_80);
        case >= 60:
          return SvgPicture.asset(BatteryIcons.bat_60);
        case >= 40:
          return SvgPicture.asset(BatteryIcons.bat_40);
        case >= 20:
          return SvgPicture.asset(BatteryIcons.bat_20);
        default:
          return SvgPicture.asset(BatteryIcons.low);
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 10,

      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 15.5,

          children: [
            Icon(Icons.bluetooth, color: Color(0xFF49D9A1), size: 22),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text(
                  "Датчики",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Подключены",
                  style: TextStyle(color: Color(0xFF49D9A1), fontSize: 10),
                ),
              ],
            ),
          ],
        ),
        Row(
          spacing: 20,

          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text(
                  "Датчик 1",
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),

                Row(
                  spacing: 5,
                  children: [
                    getBatteryIcon(firstSensorBatteryLevel),
                    Text(getFormattedBatteryLevel(firstSensorBatteryLevel)),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                Text(
                  "Датчик 2",
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),

                Row(
                  spacing: 5,
                  children: [
                    getBatteryIcon(secondSensorBatteryLevel),
                    Text(getFormattedBatteryLevel(secondSensorBatteryLevel)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
