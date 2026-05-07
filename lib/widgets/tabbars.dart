import 'package:course_widget/widgets/bottombarpage/favoris.dart';
import 'package:course_widget/widgets/bottombarpage/home.dart';
import 'package:course_widget/widgets/bottombarpage/profil.dart';
import 'package:flutter/material.dart';

class Tabbars extends StatelessWidget {
  const Tabbars({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.deepPurple[300],
          title: Text('T A B B A R', style: TextStyle(color: Colors.white)),
          centerTitle: true,
        ),
        body: Column(
          children: [
            TabBar(
              tabs: [
                Tab(icon: Icon(Icons.home, color: Colors.deepPurple)),
                Tab(icon: Icon(Icons.favorite, color: Colors.deepPurple)),
                Tab(icon: Icon(Icons.settings, color: Colors.deepPurple)),
              ],
            ),

            Expanded(
              child: TabBarView(
                children: [
                Home(),
                Favoris(),
                Profil()
              ]
              ),
            )
          ],
        ),
      ),
    );
  }
}
