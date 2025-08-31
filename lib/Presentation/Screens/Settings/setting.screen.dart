//t2 Core Packages Imports
import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_blue/flutter_blue.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../Data/Model/Governorate/governorate.dart';
import '../../../Domain/Services/Bluetooth Flutter Blue/bluetooth.service.dart';
import '../../../constants.dart';
import 'loading.screen.dart';

//t2 Dependancies Imports
//t3 Services
//t3 Models
//t1 Exports
class SettingsScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const SettingsScreen({
    Key? key,
  }) : super(
          key: key,
        );

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  //
  //SECTION - State Variables
  //t2 --Controllers
  late BluetoothCharacteristic bluetoothCharacteristic;
  static const String serviceUuid = "4fafc201-1fb5-459e-8fcc-c5c9c331914b";
  static const String characteristicUuid =
      "0000fff1-0000-1000-8000-00805f9b34fb";

  //t2 --Controllers
  //
  //t2 --State
  bool isConnected = false;
  bool isConnecting = true;
  bool isDisconnecting = false;

  //t2 --State
  //
  //t2 --Constants
  //t2 --Constants
  //!SECTION

  @override
  void initState() {
    super.initState();
    //
    //SECTION - State Variables initializations & Listeners
    //t2 --Controllers & Listeners
    //t2 --Controllers & Listeners
    //
    //t2 --State
    //t2 --State
    //
    //t2 --Late & Async Initializers
    //t2 --Late & Async Initializers
    //!SECTION
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    //
    //SECTION - State Variables initializations & Listeners
    //t2 --State
    //t2 --State
    //!SECTION
  }

  //SECTION - Stateless functions
  //!SECTION
  bool _switchValue = false;
  BluetoothDevice? _connectedDevice;

  // Future<void> disconnectFromDevice() async {
  //   if (_connectedDevice != null) {
  //     await _connectedDevice!.disconnect();
  //     _connectedDevice = null;
  //   }
  //   print("_connectedDevice $_connectedDevice");
  // }

  // Future<bool> _startScan() async {
  //   bool permissionsGranted =
  //       await PermissionHandler().getBluetoothPermission(context);
  //
  //   if (!permissionsGranted) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text(
  //             'الرجاء السماح للوصول للبلوتوث لكي تتمكن من الأتصال بالساعة'),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return false;
  //   }
  //
  //   if (_connectedDevice != null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('لقد تم الأتصال بالساعة'),
  //         backgroundColor: Colors.green,
  //       ),
  //     );
  //     return true;
  //   }
  //   Completer<bool> scanCompleter = Completer<bool>();
  //
  //   FlutterBlue flutterBlue = FlutterBlue.instance;
  //   flutterBlue.startScan(timeout: const Duration(seconds: 10));
  //   print("Scanning started");
  //
  //   StreamSubscription? scanSubscription;
  //   scanSubscription =
  //       flutterBlue.scanResults.listen((List<ScanResult> results) async {
  //     print("listening to results started");
  //
  //     for (ScanResult result in results) {
  //       if (result.device.name == "ESP32_BLE") {
  //         await _connectToDevice(result.device);
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           const SnackBar(
  //             content: Text('لقد تم الأتصال بالساعة'),
  //             backgroundColor: Colors.green,
  //           ),
  //         );
  //         scanSubscription?.cancel(); // Stop scanning once device is found
  //         scanCompleter.complete(true);
  //         return;
  //       }
  //     }
  //   });
  //
  //   // Handle timeout
  //   Future.delayed(
  //     const Duration(seconds: 10),
  //     () {
  //       if (!scanCompleter.isCompleted) {
  //         print("Scan timeout");
  //         scanSubscription?.cancel();
  //         scanCompleter.complete(false);
  //       }
  //     },
  //   );
  //
  //   return scanCompleter.future;
  // }
  //
  // Future<void> _connectToDevice(BluetoothDevice device) async {
  //   await device.connect();
  //   _connectedDevice = device;
  //   List<BluetoothService> services = await device.discoverServices();
  //   for (var service in services) {
  //     if (service.uuid.toString() == serviceUuid) {
  //       for (var characteristic in service.characteristics) {
  //         if (characteristic.uuid.toString() == characteristicUuid) {
  //           setState(() {
  //             isConnected = true;
  //             bluetoothCharacteristic = characteristic;
  //           });
  //         }
  //       }
  //     }
  //   }
  // }

  // void _writeCommand(
  //     BluetoothCharacteristic characteristic, String command) async {
  //   await characteristic.write(utf8.encode(command), withoutResponse: true);
  // }
  List<DateTime> prayersTimesList = [];
  String nextPrayer = "";
  DateTime? nextPrayerTime;
  Governorate? selectedGovernorate;

  Future<Coordinates> _getCoordinates() async {
    int selectedGovernorate = await getGovernorate();
    LatLng pos = LatLng(governorates[selectedGovernorate].latitude,
        governorates[selectedGovernorate].longitude);
    return Coordinates(pos.latitude, pos.longitude);
  }

  CalculationParameters _getCalculationParameters() {
    final params = CalculationMethod.egyptian.getParameters();
    params.madhab = Madhab.shafi;
    return params;
  }

  Future<List<DateTime>> getCurrentPrayingTimes() async {
    Coordinates myCoordinates = await _getCoordinates();
    CalculationParameters params = _getCalculationParameters();
    PrayerTimes allPrayerTimes = PrayerTimes.today(
      myCoordinates,
      params,
    );
    prayersTimesList.add(allPrayerTimes.fajr);
    prayersTimesList.add(allPrayerTimes.sunrise);
    prayersTimesList.add(allPrayerTimes.dhuhr);
    prayersTimesList.add(allPrayerTimes.asr);
    prayersTimesList.add(allPrayerTimes.maghrib);
    prayersTimesList.add(allPrayerTimes.isha);

    return prayersTimesList;
  }

  //SECTION - Action Callbacks
  //!SECTION

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;
    //t2 -Values
    //
    //t2 -Widgets

    //t2 -Widgets
    //!SECTION

    //SECTION - Build Return
    // choose location
    return Scaffold(
      appBar: AppBar(
        title: const Align(
          alignment: Alignment.centerRight,
          child: Text(
            "الأعدادات",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w400,
              fontSize: 22,
              fontFamily: "Roboto",
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                width: double.infinity,
                decoration: const ShapeDecoration(
                    shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1,
                    color: Color(0xffCAC4D0),
                  ),
                  borderRadius: BorderRadius.all(
                    Radius.circular(12),
                  ),
                )),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                  child: SizedBox(
                    height: 40,
                    width: double.infinity,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "تفاصيل الحساب",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xff79747E),
                          letterSpacing: 0.15,
                          fontFamily: "Roboto",
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: TextField(
                    controller: TextEditingController(text: "مصر"),
                    style: const TextStyle(
                      fontSize: 16,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.50,
                    ),
                    decoration: const InputDecoration(
                      enabled: false,
                      labelText: "البلاد",
                      border: OutlineInputBorder(),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.50,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: FutureBuilder(
                    future: getGovernorate(),
                    builder: (ctx, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done &&
                          snapshot.hasData) {
                        return Directionality(
                          textDirection: TextDirection.rtl,
                          child: DropdownButtonFormField<Governorate>(
                            hint: const Text('اختيار المحافظة'),
                            value: governorates[snapshot.data ?? 0],
                            onChanged: (Governorate? newValue) {
                              saveGovernorate(governorates.indexOf(newValue!));
                              setState(() {});
                            },
                            decoration: const InputDecoration(
                              enabled: false,
                              labelText: "اختيار المحافظة",
                              border: OutlineInputBorder(),
                              labelStyle: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.50,
                              ),
                            ),
                            items: governorates
                                .map<DropdownMenuItem<Governorate>>(
                                    (Governorate governorate) {
                              return DropdownMenuItem<Governorate>(
                                value: governorate,
                                child: Text(
                                  governorate.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontFamily: 'Roboto',
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: 0.50,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      }
                      return Container();
                    }),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: TextField(
                    controller: TextEditingController(text: "العربية"),
                    style: const TextStyle(
                      fontSize: 16,
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.50,
                    ),
                    decoration: const InputDecoration(
                      enabled: false,
                      labelText: "اللغة",
                      border: OutlineInputBorder(),
                      labelStyle: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.50,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: double.infinity,
                  decoration: const ShapeDecoration(
                      shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1,
                      color: Color(0xffCAC4D0),
                    ),
                    borderRadius: BorderRadius.all(
                      Radius.circular(12),
                    ),
                  )),
                  child: const Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                    child: SizedBox(
                      height: 40,
                      width: double.infinity,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "الأشعارات",
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xff79747E),
                            letterSpacing: 0.15,
                            fontFamily: "Roboto",
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // ElevatedButton(
              //     onPressed: () async {
              //       ESPBluetoothService().disconnectFromDevice();
              //       setState(() {});
              //     },
              //     child: const Text("Disconnect")),

              // if (loading) const CircularProgressIndicator(),

              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "قم بتنبيهي",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xff1D1A23),
                                  letterSpacing: 0.5,
                                  fontFamily: "Roboto",
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                "السماح باستخدام الاشعارات لتذكيرك بالصلاة",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xff494453),
                                  letterSpacing: 0.25,
                                  fontFamily: "Roboto",
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        ElevatedButton(
                            onPressed: () async {
                              await getCurrentPrayingTimes();

                              int fajrhh = prayersTimesList[0].hour;
                              int fajrmm = prayersTimesList[0].minute;

                              int sunrisehh = prayersTimesList[1].hour;
                              int sunrisemm = prayersTimesList[1].minute;

                              int dhuhrhh = prayersTimesList[2].hour;
                              int dhuhrmm = prayersTimesList[2].minute;

                              int asrhh = prayersTimesList[3].hour;
                              int asrmm = prayersTimesList[3].minute;

                              int maghribhh = prayersTimesList[4].hour;
                              int maghribmm = prayersTimesList[4].minute;

                              int ishahh = prayersTimesList[5].hour;
                              int ishamm = prayersTimesList[5].minute;

                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (BuildContext context) =>
                                      const LoadingScreen(),
                                ),
                              );
                              FlutterBlueBluetoothService()
                                  .startScan(context)
                                  .then((connected) async {
                                if (connected) {
                                  await FlutterBlueBluetoothService()
                                      .writeCommand(
                                          "ClockHour:${DateTime.now().hour}");
                                  await FlutterBlueBluetoothService()
                                      .writeCommand(
                                          "ClockMinute:${DateTime.now().minute}");

                                  await FlutterBlueBluetoothService()
                                      .writeCommand("fh:$fajrhh");
                                  await FlutterBlueBluetoothService()
                                      .writeCommand("fm:$fajrmm");

                                  await FlutterBlueBluetoothService()
                                      .writeCommand("sh:$sunrisehh");
                                  await FlutterBlueBluetoothService()
                                      .writeCommand("sm:$sunrisemm");

                                  await FlutterBlueBluetoothService()
                                      .writeCommand("dh:$dhuhrhh");
                                  await FlutterBlueBluetoothService()
                                      .writeCommand("dm:$dhuhrmm");

                                  await FlutterBlueBluetoothService()
                                      .writeCommand("ah:$asrhh");
                                  await FlutterBlueBluetoothService()
                                      .writeCommand("am:$asrmm");

                                  await FlutterBlueBluetoothService()
                                      .writeCommand("mh:$maghribhh");
                                  await FlutterBlueBluetoothService()
                                      .writeCommand("mm:$maghribmm");

                                  await FlutterBlueBluetoothService()
                                      .writeCommand("ih:$ishahh");
                                  await FlutterBlueBluetoothService()
                                      .writeCommand("im:$ishamm");

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('لقد تم تحديث الساعة بنجاح!'),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                  await FlutterBlueBluetoothService()
                                      .disconnectFromDevice();
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('لم نتمكن من الأتصال بالساعة'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                                Navigator.pop(context);
                              });
                            },
                            child: const Text("تحديث الساعة"))
                      ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    //!SECTION
  }

  @override
  void dispose() {
    //SECTION - Disposable variables
    //!SECTION
    super.dispose();
  }
}
