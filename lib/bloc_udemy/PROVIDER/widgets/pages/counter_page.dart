import 'package:course_widget/bloc_udemy/PROVIDER/model/count_type.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/widgets/simple_widgets/counter_button.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/widgets/simple_widgets/counter_text.dart';
import 'package:flutter/material.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text('Votre numéro choisi est le:'),
          CounterText(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              CounterButton(type: CountType.decrement),
              CounterButton(type: CountType.reset),
              CounterButton(type: CountType.increment),

            ],
          )
        ],
    );
  }
}