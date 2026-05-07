import 'package:course_widget/bloc_udemy/PROVIDER/providers/color_provider.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/providers/count_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    final String string = context.watch<CountProvider>().count.toString();
    return Text(string, style: TextStyle(color: context.watch<ColorProvider>().color, fontWeight: FontWeight.bold, fontSize: 35),);
  }
}
