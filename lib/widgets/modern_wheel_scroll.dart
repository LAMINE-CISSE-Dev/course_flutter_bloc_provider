import 'package:course_widget/widgets/wheelscroll/am_pm.dart';
import 'package:course_widget/widgets/wheelscroll/hours.dart';
import 'package:course_widget/widgets/wheelscroll/minutes.dart';
import 'package:flutter/material.dart';

class ModernWheelScroll extends StatefulWidget {
  const ModernWheelScroll({super.key});

  @override
  State<ModernWheelScroll> createState() => _ModernWheelScrollState();
}

class _ModernWheelScrollState extends State<ModernWheelScroll> {
  int currentHours = 0;

  late FixedExtentScrollController _controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _controller = FixedExtentScrollController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 70,
            child: ListWheelScrollView.useDelegate(
              controller: _controller,
              itemExtent: 50,
              perspective: 0.005,
              diameterRatio: 1.2,
              physics: FixedExtentScrollPhysics(),
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: 24,
                builder: (context, index) {
                  return MyHours(hours: index);
                },
              ),
            ),
          ),
          SizedBox(width: 10),
          Container(
            width: 70,
            child: ListWheelScrollView.useDelegate(
              itemExtent: 50,
              perspective: 0.005,
              diameterRatio: 1.2,
              physics: FixedExtentScrollPhysics(),
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: 60,
                builder: (context, index) {
                  return MyMinutes(mins: index);
                },
              ),
            ),
          ),
          SizedBox(width: 10),
          // AM or PM
          Container(
            width: 70,
            child: ListWheelScrollView.useDelegate(
              itemExtent: 50,
              perspective: 0.005,
              diameterRatio: 1.2,
              physics: FixedExtentScrollPhysics(),
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: 2,
                builder: (context, index) {
                  if (index == 0) {
                    return AmPm(isItAM: true);
                  } else {
                    return AmPm(isItAM: false);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
