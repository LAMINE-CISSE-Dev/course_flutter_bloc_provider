import 'package:course_widget/bloc_udemy/bloc_timer/bloc/bloc/timer_bloc.dart';
import 'package:course_widget/bloc_udemy/bloc_timer/bloc/bloc/timer_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BackgroundAnimated extends StatelessWidget {
  // const BackgroundAnimated({super.key});

  @override
  Widget build(BuildContext context) {
    List<Color> colors = [
      Theme.of(context).colorScheme.primaryContainer,
      Theme.of(context).colorScheme.primaryContainer,
      Theme.of(context).colorScheme.primary,
    ];
    return BlocBuilder<TimerBloc, TimerState>(
      buildWhen: (prev, cur) => prev.runtimeType != cur.runtimeType,
      builder: (context, state) {
        final position =
            context.select((TimerBloc bloc) => bloc.state.duration) / 60;
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0, position, 1],
            ),
          ),
        );
      },
    );
  }
}
