import 'package:course_widget/widgets/bottombarpage/favoris.dart';
import 'package:course_widget/widgets/bottombarpage/home.dart';
import 'package:course_widget/widgets/bottombarpage/profil.dart';
import 'package:flutter/material.dart';

class Drawers extends StatelessWidget {
  const Drawers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[100],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[300],
        title: Text('D R A W E R'),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.deepPurple[200],
          child: ListView(
            children: [
              DrawerHeader(
                child: Center(
                  child: Text('L O G O', style: TextStyle(fontSize: 35)),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home', style: TextStyle(fontSize: 20)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Home()),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.favorite_rounded),
                title: Text('Favoris', style: TextStyle(fontSize: 20)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Favoris()),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Paramètres', style: TextStyle(fontSize: 20)),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Profil()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
