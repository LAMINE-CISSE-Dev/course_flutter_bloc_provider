import 'package:course_widget/bloc_udemy/bloc_cubit/cubit/color_cubit.dart';
import 'package:course_widget/bloc_udemy/bloc_cubit/ui/color_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WidgetProvider extends StatelessWidget {
  const WidgetProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ColorCubit(),
      child: ColorScaffold(),);
  }
}