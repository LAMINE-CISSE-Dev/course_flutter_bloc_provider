import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class Slidables extends StatelessWidget {
  const Slidables({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Slidable(
          endActionPane: ActionPane(
            motion: DrawerMotion(),
            children: [
            SlidableAction(
              flex: 2,
              backgroundColor: Colors.red,
              onPressed: ((context){
              //  call number
              }),
              icon: Icons.delete
              ),

              SlidableAction(
              backgroundColor: Colors.blue,
              onPressed: ((context){
              //  call number
              }),
              icon: Icons.edit
              ),
              
          ]),
          // endActionPane: ,
          child: Container(
            color: Colors.grey,
            width: double.infinity,
            child: ListTile(
              leading: Icon(Icons.person),
              title: Text('Lamine CISSE'),
              subtitle: Text('+221 78 595 33 36'),
            ),
          ),
        ),
      ),
    );
  }
}