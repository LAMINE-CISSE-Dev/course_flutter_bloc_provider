import 'dart:async';

import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/bloc.dart';

class CounterBloc extends Bloc {
  int counter = 0;

  final StreamController<int> _streamController = StreamController<int>();

  Sink<int> get sink => _streamController.sink;

  Stream<int> get stream => _streamController.stream;

  increment() {
    counter++;
    sink.add(counter);
  }

  decrement() {
    counter--;
    sink.add(counter);
  }

  CounterBloc() {
    sink.add(counter);
  }


  @override
  dispose() {
    _streamController.close();
  }
}
