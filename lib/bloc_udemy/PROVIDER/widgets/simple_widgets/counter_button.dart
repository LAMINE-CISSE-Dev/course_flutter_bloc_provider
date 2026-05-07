import 'package:course_widget/bloc_udemy/PROVIDER/model/count_type.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/providers/color_provider.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/providers/count_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class CounterButton extends StatelessWidget {
  CountType type;
  CounterButton({required this.type});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FloatingActionButton(
          backgroundColor: context.watch<ColorProvider>().color,
          onPressed: (() => handleAction(context)),
          heroTag: type,
          child: type.getIcon(),
        ),
      ],
    );
  }

   handleAction(BuildContext context) {
    switch (type) {
      case CountType.increment:
        context.read<CountProvider>().incrementCounter();
        break;

      case CountType.decrement:
        context.read<CountProvider>().decrementCounter();
        break;

      case CountType.reset:
        context.read<CountProvider>().resetCounter();
        break;
    }
  }
}
