import 'dart:math';

import 'package:adhan/adhan.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:quran/quran.dart' as quran;
import 'package:quran/quran.dart';

import '../../../Domain/Services/Notification/notification.service.dart';

class PrayerTimesService {
  PrayerTimesService._();

  factory PrayerTimesService() {
    _instance ??= PrayerTimesService._();
    return _instance!;
  }

  static PrayerTimesService? _instance;

  List<String> prayersNames = [
    "الفجر",
    "الشروق",
    "الظهر",
    "العصر",
    "المغرب",
    "العشاء",
  ];
  static List<DateTime> prayersTimesList = [];
  static String nextPrayer = "";
  static DateTime? nextPrayerTime;

  Future<List<DateTime>> getCurrentPrayingTimes() async {
    Coordinates myCoordinates = _getCoordinates();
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

  Coordinates _getCoordinates() {
    LatLng pos = const LatLng(29.0661274, 31.0993845);
    return Coordinates(pos.latitude, pos.longitude);
  }

  CalculationParameters _getCalculationParameters() {
    final params = CalculationMethod.egyptian.getParameters();
    params.madhab = Madhab.hanafi;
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
}
