import 'package:course_widget/bloc_udemy/PROVIDER/providers/color_provider.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/providers/count_provider.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/providers/todo_provider.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/widgets/pages/tab_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountProvider()),
        ChangeNotifierProvider(create: (_) => ColorProvider()),
        ChangeNotifierProvider(create: (_) => TodoProvider()),

      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: context.watch<ColorProvider>().color,
        ),
      ),
      // theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      // home: MultiBlocProvider(
      //   providers: [
      //     BlocProvider(
      //       create: (context) => CounterBloc(),
      //     ),
      //   ],
      //   child: Practice(),
      // ),
      home: TabPage(),
    );
  }
}
