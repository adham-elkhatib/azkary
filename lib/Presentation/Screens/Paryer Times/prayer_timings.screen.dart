//t2 Core Packages Imports
// import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'dart:math';

import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quran/quran.dart';

import '../../../Domain/Services/Notification/notification.service.dart';
import '../../../constants.dart';

//t2 Dependencies Imports
//t3 Services
//t3 Models
//t1 Exports
class PrayerTimingsScreen extends StatefulWidget {
  //SECTION - Widget Arguments
  //!SECTION
  //
  const PrayerTimingsScreen({
    super.key,
  });

  @override
  State<PrayerTimingsScreen> createState() => _PrayerTimingsScreenState();
}

class _PrayerTimingsScreenState extends State<PrayerTimingsScreen> {
  //
  //SECTION - State Variables
  //t2 --Controllers
  //t2 --Controllers
  //
  //t2 --State
  List<DateTime> prayersTimes = [];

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

  List<String> prayersNames = [
    "الفجر",
    "الشروق",
    "الظهر",
    "العصر",
    "المغرب",
    "العشاء",
  ];
  List<DateTime> prayersTimesList = [];
  String nextPrayer = "";
  DateTime? nextPrayerTime;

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

    nextPrayer = prayersNames[allPrayerTimes.nextPrayer().index - 1];
    nextPrayerTime = prayersTimesList[allPrayerTimes.nextPrayer().index - 1];

    _schedulePrayerNotifications(allPrayerTimes);
    _scheduleRandomVerseNotifications();

    return prayersTimesList;
  }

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

  void _schedulePrayerNotifications(PrayerTimes prayerTimes) {
    _scheduleNotification(
        0, "موعد الصلاة", "حان موعد صلاة الفجر", prayerTimes.fajr);
    _scheduleNotification(
        1, "موعد الصلاة", "حان موعد صلاة الشروق", prayerTimes.sunrise);
    _scheduleNotification(
        2, "موعد الصلاة", "حان موعد صلاة الظهر", prayerTimes.dhuhr);
    _scheduleNotification(
        3, "موعد الصلاة", "حان موعد صلاة العصر", prayerTimes.asr);
    _scheduleNotification(
        4, "موعد الصلاة", "حان موعد صلاة المغرب", prayerTimes.maghrib);
    _scheduleNotification(
        5, "موعد الصلاة", "حان موعد صلاة العشاء", prayerTimes.isha);
  }

  void _scheduleNotification(
      int id, String title, String body, DateTime scheduleTime) {
    NotificationService.scheduleNotification(
      id: id,
      title: title,
      body: body,
      scheduleTime: scheduleTime,
    );
  }

  void _scheduleRandomVerseNotifications() {
    DateTime now = DateTime.now();
    Random random = Random();
    List<int> ids = [
      6,
      7,
      8,
      9,
      10,
      11,
      12,
      13,
      14,
      15,
    ];
    for (int i = 0; i < 10; i++) {
      DateTime notificationTime = DateTime(
        now.year,
        now.month,
        now.day,
        random.nextInt(24),
        random.nextInt(60),
      );

      RandomVerse randomVerse = RandomVerse();

      NotificationService.scheduleNotification(
        id: ids[i],
        title: quran.getSurahNameArabic(randomVerse.surahNumber),
        body: randomVerse.verse,
        scheduleTime: notificationTime,
      );
    }
  }

  //SECTION - Action Callbacks
  //!SECTION

  @override
  Widget build(BuildContext context) {
    //SECTION - Build Setup
    //t2 -Values
    //double w = MediaQuery.of(context).size.width;
    //double h = MediaQuery.of(context).size.height;
    //t2 -Values

    //t2 -Widgets
    prayerTimeCard(int prayerId, String trailing) {
      List<String> prayersNames = [
        "الفجر",
        "الشروق",
        "الظهر",
        "العصر",
        "المغرب",
        "العشاء",
      ];
      String title = prayersNames[prayerId];
      return Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: const BorderSide(width: 1, color: Color(0xFFCAC4D0)),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  trailing,
                  style: const TextStyle(
                    fontFamily: "Roboto",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: "Roboto",
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    // letter-spacing: 0.15000000596046448px,
                    // text-align: right,
                  ),
                ),
              ],
            ),
          ));
    }

    nextPrayerCard(String name, String time) {
      return Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          width: double.infinity,
          decoration: ShapeDecoration(
            color: const Color(0xff73537A),
            shape: RoundedRectangleBorder(
              side: const BorderSide(width: 1, color: Color(0xFFCAC4D0)),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  time,
                  style: const TextStyle(
                    fontFamily: "Roboto",
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                Column(
                  children: [
                    const Text(
                      "الصلاة القادمة",
                      style: TextStyle(
                        fontFamily: "Roboto",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      name,
                      style: const TextStyle(
                        fontFamily: "Roboto",
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        // letter-spacing: 0.15000000596046448px,
                        // text-align: right,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ));
    }

    //t2 -Widgets
    //!SECTION
    //SECTION - Build Return
    return Scaffold(
      appBar: AppBar(
        leading: null,
        title: const Align(
          alignment: Alignment.centerRight,
          child: Text(
            "مواقيت الصلاة",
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
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: FutureBuilder<List<DateTime>>(
          future: getCurrentPrayingTimes(),
          builder:
              (BuildContext context, AsyncSnapshot<List<DateTime>> snapshot) {
            if (snapshot.hasData && prayersTimesList.isNotEmpty) {
              return ListView(
                children: [
                  nextPrayerCard(
                    nextPrayer,
                    DateFormat.jm().format(nextPrayerTime ?? DateTime.now()),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: prayerTimeCard(
                      0,
                      DateFormat.jm().format(prayersTimesList[0]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: prayerTimeCard(
                      1,
                      DateFormat.jm().format(prayersTimesList[1]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: prayerTimeCard(
                      2,
                      DateFormat.jm().format(prayersTimesList[2]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: prayerTimeCard(
                      3,
                      DateFormat.jm().format(prayersTimesList[3]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: prayerTimeCard(
                      4,
                      DateFormat.jm().format(prayersTimesList[4]),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: prayerTimeCard(
                      5,
                      DateFormat.jm().format(prayersTimesList[5]),
                    ),
                  ),
                ],
              );
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          },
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
