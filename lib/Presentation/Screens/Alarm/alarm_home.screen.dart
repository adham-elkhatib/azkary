import 'package:azkar/Presentation/Screens/Alarm/set_alarm.screen.dart';
import 'package:flutter/material.dart';

import '../../../Data/Model/Alarm/alarm.dart';

class AlarmHomePage extends StatefulWidget {
  const AlarmHomePage({super.key});

  @override
  _AlarmHomePageState createState() => _AlarmHomePageState();
}

class _AlarmHomePageState extends State<AlarmHomePage> {
  List<Alarm> alarms = [
    Alarm(time: '07:00 AM', label: 'Wake up'),
    Alarm(time: '08:30 AM', label: 'Workout'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('المبهات'),
      ),
      body: ListView.builder(
        itemCount: alarms.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(alarms[index].time),
            subtitle: Text(alarms[index].label),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SetAlarmPage()),
          ).then((value) {
            if (value != null) {
              setState(() {
                alarms.add(value);
              });
            }
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
