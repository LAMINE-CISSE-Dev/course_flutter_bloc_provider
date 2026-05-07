import 'package:course_widget/widgets/posts/post1.dart';
import 'package:course_widget/widgets/posts/post2.dart';
import 'package:course_widget/widgets/posts/post3.dart';
import 'package:flutter/material.dart';

class Pageviews extends StatelessWidget {
  // const Pageviews({super.key});

  final _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
      controller: _controller,
      scrollDirection: Axis.vertical,
      children: [
        Post1(),
        Post2(),
        Post3(),
      ],
    ));
  }
}
