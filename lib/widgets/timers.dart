import 'dart:async';

import 'package:flutter/material.dart';

class Timers extends StatefulWidget {
  const Timers({super.key});

  @override
  State<Timers> createState() => _TimersState();
}

class _TimersState extends State<Timers> {
  int nb = 5;

  void _startCountDown() {
    Timer.periodic(Duration(seconds: 1), (timer) {
      if (nb > 0) {
        setState(() {
          nb--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(nb == 0 ? 'DONE' : nb.toString(), style: TextStyle(fontSize: 50)),
            MaterialButton(
              color: Colors.deepPurple,
              onPressed: _startCountDown,
              child: Text(
                'S T A R T',
                style: TextStyle(color: Colors.white, fontSize: 30),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
