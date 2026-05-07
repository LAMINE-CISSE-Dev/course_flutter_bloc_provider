import 'package:flutter/material.dart';

class AmPm extends StatelessWidget {
  final bool isItAM;
  AmPm({required this.isItAM});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Container(
        child: Center(
          child: Text(
            isItAM == true ? 'am' : 'pm',
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
