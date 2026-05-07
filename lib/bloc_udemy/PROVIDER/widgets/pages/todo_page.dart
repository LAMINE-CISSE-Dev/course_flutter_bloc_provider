import 'package:course_widget/bloc_udemy/PROVIDER/providers/color_provider.dart';
import 'package:course_widget/bloc_udemy/PROVIDER/providers/todo_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: context.watch<TodoProvider>().controller,
                  decoration: InputDecoration(hintText: "Ajouter"),
                ),
              ),
              IconButton(
                onPressed: () {
                  // ce code permet de fermer notre clavier automatiquement apres saisi
                  FocusScope.of(context).requestFocus(FocusNode());
                  // permet de lire le provider
                  context.read<TodoProvider>().add();
                },
                icon: Icon(Icons.send),
              ),
            ],
          ),
        ),
        const Divider(),
        Expanded(child: ListView.separated(
          separatorBuilder: ((context, index) => const Divider()),
          itemCount: context.watch<TodoProvider>().toDos.length,
          itemBuilder: (context, index) {
            final String string = context.watch<TodoProvider>().toDos[index];
            return ListTile(
            title: Text(string),
            trailing: IconButton(onPressed: (()=> context.read<TodoProvider>().remove(string)), icon: Icon(Icons.delete, color: context.watch<ColorProvider>().color,)),
            );
          },
        ),)
      ],
    );
  }
}
