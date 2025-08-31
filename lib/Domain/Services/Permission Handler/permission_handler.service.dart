import 'package:flutter/cupertino.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../Helpers/SnackBar/snackbar.helper.dart';

class PermissionHandler {
  Future<bool> getBluetoothPermission(BuildContext context) async {
    await Permission.bluetoothScan.request();
    await Permission.bluetoothConnect.request();

    bool bluetoothScanStatus = await Permission.bluetoothScan.status.isGranted;
    bool bluetoothConnectStatus =
        await Permission.bluetoothConnect.status.isGranted;
    if (bluetoothScanStatus && bluetoothConnectStatus) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> getScheduleExactAlarmPermission(BuildContext context) async {
    await Permission.scheduleExactAlarm.request();

    bool scheduleExactAlarmScanStatus =
        await Permission.scheduleExactAlarm.status.isGranted;

    if (!scheduleExactAlarmScanStatus) {
      SnackbarHelper.showTemplated(context,
          title:
              'الرجاء السماح بالوصول الى الأذن بالسماح لكي تتمكن من التمتع بتجربة افضل');
      return false;
    } else {
      return true;
    }
  }
}
