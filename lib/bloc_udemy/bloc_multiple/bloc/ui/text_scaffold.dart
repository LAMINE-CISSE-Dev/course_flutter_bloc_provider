import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/bloc_provider.dart';
import 'package:course_widget/bloc_udemy/bloc_multiple/bloc/text_bloc.dart';
import 'package:flutter/material.dart';

class TextScaffold extends StatelessWidget {
  const TextScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<TextBloc>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Mon texte"), elevation: 7),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          TextField(
            decoration: InputDecoration(hintText: "Entrez du texte"),
            onChanged: (str) {
              bloc?.udapteText(str);
            },
          ),

          StreamBuilder<String>(
            stream: bloc?.stream,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Text('snapshot null');
              } else if (snapshot.data! == "") {
                return Text("Texte vide");
              } else {
                return Text(snapshot.data!);
              }
            },
          ),
        ],
      ),
    );
  }
}
