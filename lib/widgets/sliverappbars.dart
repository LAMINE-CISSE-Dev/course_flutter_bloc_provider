import 'package:flutter/material.dart';

class Sliverappbars extends StatelessWidget {
  const Sliverappbars({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[100],
      body: CustomScrollView(
        slivers: [
            
          SliverAppBar(
            iconTheme: IconThemeData(color: Colors.white),
            expandedHeight: 300,
            backgroundColor: Colors.deepPurple[300],
            leading: Icon(Icons.menu),
            floating: true,
            pinned: true,
            // title: Text("S L I V E R A P P B A R", style: TextStyle(color: Colors.white),),
            centerTitle: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(color: Colors.pink,),
              title: Text("S L I V E R A P P B A R", style: TextStyle(color: Colors.white),),
              centerTitle: true,
            ),
            ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  color: Colors.deepPurple[300],
                  height: 400,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  color: Colors.deepPurple[300],
                  height: 400,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  color: Colors.deepPurple[300],
                  height: 400,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  color: Colors.deepPurple[300],
                  height: 400,
                ),
              ),
            ),
          ),
          
        ],
      ),
    );
  }
}
