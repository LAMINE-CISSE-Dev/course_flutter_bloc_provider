import 'package:course_widget/bloc_udemy/les_streams/bloc/counter_bloc.dart';
import 'package:flutter/material.dart';

class MainScaffold extends StatelessWidget {
  const MainScaffold({super.key});

  static final bloc = CounterBlocs();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mon counter avec Bloc")),
      body: StreamBuilder(
        stream: bloc.stream,
        builder: (context, snapshot) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  textAlign: TextAlign.center,
                  "Vous avez appuyé sur le bouton: ",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  "${snapshot.data ?? 0} fois",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ],
            ),
          );
        },
      ),

      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            onPressed: () {
              bloc.incrementCounter();
            },
            child: Icon(Icons.add),
          ),
          SizedBox(width: 10,),
          FloatingActionButton(
            onPressed: () {
              bloc.decrementCounter();
            },
            child: Icon(Icons.remove),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
