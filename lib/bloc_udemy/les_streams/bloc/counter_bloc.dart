import 'dart:async';

import 'package:course_widget/bloc_udemy/les_streams/bloc/bloc.dart' show Bloc;

class CounterBlocs extends Bloc {
  // valeur de notre counter
  int counter = 0;

  //Création de mon StreamController
  final StreamController<int> _streamController = StreamController<int>();

  // Entrée de notre Stream(Envoyer les données dans le SC)
  Sink<int> get sink => _streamController.sink;

  // Sortie de notre Stream(Récupérer les données dans le SC)
  Stream<int> get stream => _streamController.stream;

  // Logique de travail pour l'incrémentation
  incrementCounter() {
    counter++;
    sink.add(counter);
  }

  decrementCounter() {
    counter--;
    sink.add(counter);
  }

  dispose() {
    // ferme the stream
    _streamController.close();
  }
}
