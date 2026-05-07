import 'package:flutter/material.dart';

class Animationicons extends StatefulWidget {
  const Animationicons({super.key});

  @override
  State<Animationicons> createState() => _AnimationiconsState();
}

class _AnimationiconsState extends State<Animationicons>
    with SingleTickerProviderStateMixin {
  // Create the animation controller
  late AnimationController _animationController;
  // initiation the animation controller

  bool videoPlaying = false;
  void _iconTapped() {
    if (videoPlaying == false) {
      _animationController.forward();
      videoPlaying = true;
    } else {
      _animationController.reverse();
      videoPlaying = false;
    }
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
  }

  // method for when user taps icon
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: _iconTapped,
          child: AnimatedIcon(
            icon: AnimatedIcons.play_pause,
            progress: _animationController,
            size: 120,
          ),
        ),
      ),
    );
  }
}
