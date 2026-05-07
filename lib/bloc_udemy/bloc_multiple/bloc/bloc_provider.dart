import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/bloc.dart';
import 'package:flutter/material.dart';

class BlocProvider<T extends Bloc> extends StatefulWidget {
  // notre bloc que l'on va utiliser
  final T bloc;

  // widget en charge du bloc
  final Widget child;

  // constructor
  const BlocProvider({super.key, required this.child, required this.bloc});

  // configurer mon Bloc
  static T? of<T extends Bloc>(BuildContext context) {
    final BlocProvider<T>? provider = context
        .findAncestorWidgetOfExactType<BlocProvider<T>>();

    return provider?.bloc;
  }

  @override
  BlocState createState() => BlocState();
}

class BlocState<T> extends State<BlocProvider> {
  @override
  Widget build(BuildContext context) => widget.child;

  @override
  void dispose() {
    widget.bloc.dispose();
    super.dispose();
  }
}
