// import 'dart:async';
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_blue_plus/flutter_blue_plus.dart';
//
// import '../Permission Handler/permission_handler.service.dart';
//
// class FlutterBluePlusBluetoothService {
//   String serviceUuid = "4fafc201-1fb5-459e-8fcc-c5c9c331914b";
//   String characteristicUuid = "0000fff1-0000-1000-8000-00805f9b34fb";
//
//   FlutterBluePlusBluetoothService._();
//
//   factory FlutterBluePlusBluetoothService() {
//     _instance ??= FlutterBluePlusBluetoothService._();
//     return _instance!;
//   }
//
//   static FlutterBluePlusBluetoothService? _instance;
//
//   BluetoothDevice? _connectedDevice;
//   BluetoothCharacteristic? _characteristic;
//
//   Future<bool> startScan(BuildContext context) async {
//     bool permissionsGranted =
//         await PermissionHandler().getBluetoothPermission(context);
//
//     if (!permissionsGranted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//               'الرجاء السماح للوصول للبلوتوث لكي تتمكن من الأتصال بالساعة'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return false;
//     }
//
//     if (_connectedDevice != null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('لقد تم الأتصال بالساعة بالفعل'),
//           backgroundColor: Colors.green,
//         ),
//       );
//       return true;
//     }
//
//     Completer<bool> scanCompleter = Completer<bool>();
//
//     // FlutterBluePlus flutterBlue = FlutterBluePlus.instance;
//     FlutterBluePlus.startScan(timeout: const Duration(seconds: 10));
//
//     print("Scanning started");
//     StreamSubscription? scanSubscription;
//     scanSubscription =
//         FlutterBluePlus.scanResults.listen((List<ScanResult> results) async {
//       for (ScanResult result in results) {
//         print("result $result");
//         if (result.device.platformName == "ESP32_BLE") {
//           print("Device Found");
//           await connectToDevice(result.device);
//           scanSubscription?.cancel();
//           scanCompleter.complete(true);
//           return;
//         }
//       }
//     });
//
//     // Handle timeout
//     await Future.delayed(const Duration(seconds: 10), () {
//       if (!scanCompleter.isCompleted) {
//         print("Scan timeout");
//         scanSubscription?.cancel();
//         scanCompleter.complete(false);
//       }
//     });
//
//     return await scanCompleter.future;
//   }
//
//   bool isConnectedToESP32() {
//     print("isConnectedToESP32: $_connectedDevice");
//     return _connectedDevice != null;
//   }
//
//   // Function to connect to a Bluetooth device
//   Future<void> connectToDevice(BluetoothDevice device) async {
//     if (_connectedDevice != null) {
//       await _connectedDevice!.disconnect();
//     }
//
//     await device.connect();
//     _connectedDevice = device;
//     print("device is $device");
//     print("_connectedDevice is $_connectedDevice");
//
//     List<BluetoothService>? services =
//         await _connectedDevice?.discoverServices();
//     for (var service in services!) {
//       if (service.uuid.toString() == serviceUuid) {
//         for (var characteristic in service.characteristics) {
//           if (characteristic.uuid.toString() == characteristicUuid) {
//             _characteristic = characteristic;
//             return;
//           }
//         }
//       }
//     }
//     // If the connection fails or characteristic is not found, reset _connectedDevice
//     _connectedDevice = null;
//   }
//
//   // Function to disconnect from the connected device
//   Future<void> disconnectFromDevice() async {
//     print("disconnectFromDevice: $_connectedDevice");
//
//     if (_connectedDevice != null) {
//       await _connectedDevice!.disconnect();
//       _connectedDevice = null;
//     }
//   }
//
//   // Function to write command to the connected device
//   void writeCommand(String command) async {
//     print("current characteristic $_characteristic");
//     if (_characteristic != null) {
//       await _characteristic?.write(utf8.encode(command), withoutResponse: true);
//     }
//   }
// }
//
// // class ESPBluetoothService {
// //   final String serviceUuid = "4fafc201-1fb5-459e-8fcc-c5c9c331914b";
// //   final String characteristicUuid = "0000fff1-0000-1000-8000-00805f9b34fb";
// //
// //   BluetoothDevice? _connectedDevice;
// //   BluetoothCharacteristic? _characteristic;
// //
//
// //
// //
//
// //
// //   Future<void> disconnectFromDevice() async {
// //     if (_connectedDevice != null) {
// //       await _connectedDevice!.disconnect();
// //       _connectedDevice = null;
// //     }
// //     print("_connectedDevice $_connectedDevice");
// //   }
// //
//
// // }
