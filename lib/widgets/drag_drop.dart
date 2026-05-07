import 'package:flutter/material.dart';

class DragDrop extends StatefulWidget {
  const DragDrop({super.key});

  @override
  State<DragDrop> createState() => _DragDropState();
}

class _DragDropState extends State<DragDrop> {
  final List myTiles = ['A', 'B', 'C', 'D', 'E', 'F', 'G'];

  // Reorder method
  void updateMyTiles(int oldIndex, int newIndex) {
    setState(() {
      // an ajustment is needed when moving the tile down the list
      if (oldIndex < newIndex) {
        newIndex--;
      }
      // get the tile we are moving
      final tile = myTiles.removeAt(oldIndex);
      // place the tile in the new postision
      myTiles.insert(newIndex, tile);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ReorderableListView(
        onReorder: updateMyTiles,
        children: [
          for (final tile in myTiles)
            ListTile(key: ValueKey(tile), title: Text(tile)),
        ],
      ),
    );
  }
}
