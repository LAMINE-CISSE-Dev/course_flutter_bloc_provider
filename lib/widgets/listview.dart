import 'package:course_widget/widgets/widget_enum/square.dart';
import 'package:course_widget/widgets/widget_enum/square_circle.dart';
import 'package:flutter/material.dart';

class Listviews extends StatelessWidget {
  Listviews({super.key});

  final List _post = ['post 1', 'post 2', 'post 3', 'post 4'];
  final List _stories = ['storie 1', 'storie 2', 'storie 3', 'storie 4', 'storie 1', 'storie 2', 'storie 3', 'storie 4'];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // instagram stories
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _stories.length,
              itemBuilder: (context, index) {
                return SquareCircle(child: _stories[index]);
              },
            ),
          ),

          // instagram posts
          Expanded(
            child: ListView.builder(
              itemCount: _post.length,
              itemBuilder: (context, index) {
                return MySquare(child: _post[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
