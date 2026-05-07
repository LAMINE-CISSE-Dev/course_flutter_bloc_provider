import 'package:flutter/material.dart';

class ColumnRow extends StatelessWidget {
  const ColumnRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            height: 100,
            color: Colors.green,
          ),
          Container(
            height: 100,
            width: 200,
            color: Colors.amber,
          ),
          Container(
            height: 100,
            width: 200,
            color: Colors.red,
          )
        ],
      ),
    );
  }
}