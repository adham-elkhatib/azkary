import 'package:flutter/material.dart';

import '../../../Data/Model/Alarm/alarm.dart';

class SetAlarmPage extends StatelessWidget {
  final TextEditingController timeController = TextEditingController();
  final TextEditingController labelController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ضبط المنبه'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: timeController,
              decoration: const InputDecoration(
                labelText: 'الوقت',
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: labelController,
              decoration: const InputDecoration(
                labelText: 'العنوان',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (timeController.text.isNotEmpty &&
                    labelController.text.isNotEmpty) {
                  Navigator.pop(
                    context,
                    Alarm(
                      time: timeController.text,
                      label: labelController.text,
                    ),
                  );
                } else {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Error'),
                      content: const Text('Please fill all fields.'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('موافق'),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: Text('ضبط المنبه'),
            ),
          ],
        ),
      ),
    );
  }
}
