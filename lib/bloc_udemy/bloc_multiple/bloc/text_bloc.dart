import 'dart:async';

import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/bloc.dart';

class TextBloc extends Bloc {

  String text = "";

  final StreamController<String> _streamController = StreamController<String>();

  Sink<String> get sink => _streamController.sink;

  Stream<String> get stream => _streamController.stream;

  udapteText(String newText) {
    text = newText;
    sink.add(text);
  }

  TextBloc() {
    sink.add(text);
  }

  @override
  dispose() {
    _streamController.close();
  }
}
