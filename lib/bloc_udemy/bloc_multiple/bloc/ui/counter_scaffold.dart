import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/bloc_provider.dart';
import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/counter_bloc.dart';
import 'package:flutter/material.dart';

class CounterScaffold extends StatelessWidget {
  const CounterScaffold({super.key});


  @override
  Widget build(BuildContext context) {
   final bloc = BlocProvider.of<CounterBloc>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Counter'),),
      body: StreamBuilder<int>(
        stream: bloc?.stream,
        builder: (context, snapshot) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Vous avez appuyé sur le button:"),
                Text("${snapshot.data ?? 0} fois"),
              ],
            ),
          );
        },
      ),

      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(onPressed: bloc?.increment, child: Icon(Icons.add),),
          SizedBox(width: 10,),
          FloatingActionButton(onPressed: bloc?.decrement, child: Icon(Icons.remove),)
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
