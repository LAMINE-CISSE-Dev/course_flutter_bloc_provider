import 'package:flutter/material.dart';

class Timepickers extends StatefulWidget {
  const Timepickers({super.key});

  @override
  State<Timepickers> createState() => _TimepickersState();
}

class _TimepickersState extends State<Timepickers> {
  TimeOfDay _timeOfDay = TimeOfDay.now();
  void _showtimePicker() {
    showTimePicker(context: context, initialTime: TimeOfDay.now()
    ).then((value) {
      setState(() {
        _timeOfDay = value!;
      });
    });
    ;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(_timeOfDay.format(context).toString(), style: TextStyle(fontSize: 50)),
            ElevatedButton(
              onPressed: _showtimePicker,
              child: Text('PICKER TIMER'),
            ),
          ],
        ),
      ),
    );
  }
}
