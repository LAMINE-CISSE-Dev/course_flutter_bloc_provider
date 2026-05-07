import 'package:flutter/material.dart';

class Simpleslider extends StatefulWidget {
  const Simpleslider({super.key});

  @override
  State<Simpleslider> createState() => _SimplesliderState();
}

class _SimplesliderState extends State<Simpleslider> {
  double _currentValue = 0;

  void _slidernumber(value) {
    setState(() {
      _currentValue = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(_currentValue.toString(), style: TextStyle(fontSize: 50, color: Colors.red)),
            Slider(
              value: _currentValue,
              min: 0,
              max: 50,
              divisions: 25,
              activeColor: Colors.red,
              inactiveColor: Colors.red[100],
              thumbColor: Colors.black,
              label: _currentValue.toString(),
              onChanged: _slidernumber),
          ],
        ),
      ),
    );
  }
}
