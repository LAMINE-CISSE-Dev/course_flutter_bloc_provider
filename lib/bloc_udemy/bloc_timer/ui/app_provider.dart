import 'package:course_widget/bloc_udemy/bloc_timer/bloc/bloc/timer_bloc.dart';
import 'package:course_widget/bloc_udemy/bloc_timer/model/timer_model.dart';
import 'package:course_widget/bloc_udemy/bloc_timer/ui/main_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppProvider extends StatelessWidget {
  const AppProvider({super.key});

  final SecondsTicker secondsTicker = const SecondsTicker();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimerBloc(secondsTicker: secondsTicker),
      child: MainScaffold(),
    );
  }
}