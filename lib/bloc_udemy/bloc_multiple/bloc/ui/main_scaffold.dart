import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/bloc_provider.dart';
import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/counter_bloc.dart';
import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/text_bloc.dart';
import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/ui/counter_scaffold.dart';
import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/ui/text_scaffold.dart';
import 'package:flutter/material.dart';

class MainScaffold extends StatelessWidget {
  final String title;
  const MainScaffold({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), elevation: 7),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            OutlinedButton(
              onPressed: () {
                final route = MaterialPageRoute(
                  builder: (context) {
                    return BlocProvider(
                      bloc: CounterBloc(),
                      child: CounterScaffold(),
                    );
                  },
                );

                Navigator.of(context).push(route);
              },
              child: Text('Counter'),
            ),
            OutlinedButton(
              onPressed: () {
                final route = MaterialPageRoute(
                  builder: (context) {
                    return BlocProvider(
                      bloc: TextBloc(),
                      child: TextScaffold(),
                    );
                  },
                );

                Navigator.of(context).push(route);
              },
              child: Text('Texte'),
            ),
          ],
        ),
      ),
    );
  }
}
