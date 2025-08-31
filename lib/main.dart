// import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:azkar/theme.dart';
import 'package:flutter/material.dart';

import 'Domain/Services/Notification/notification.service.dart';
import 'Presentation/Screens/Home/home.screen.dart';
import 'Presentation/Screens/splash.screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.initialize();
  // await AndroidAlarmManager.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: MaterialTheme.lightScheme().toColorScheme(),
      ),
      // highContrastTheme: ThemeData(
      //   useMaterial3: true,
      //   colorScheme: MaterialTheme.lightHighContrastScheme().toColorScheme(),
      // ),
      // darkTheme: ThemeData(
      //   useMaterial3: true,
      //   colorScheme: MaterialTheme.darkScheme().toColorScheme(),
      // ),
      // highContrastDarkTheme: ThemeData(
      //   useMaterial3: true,
      //   colorScheme: MaterialTheme.darkHighContrastScheme().toColorScheme(),
      // ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
      },
      home: const HomeScreen(),
    );
  }
}
