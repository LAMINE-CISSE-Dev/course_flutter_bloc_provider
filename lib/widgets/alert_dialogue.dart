import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AlertDialogues extends StatefulWidget {
  const AlertDialogues({super.key});

  @override
  State<AlertDialogues> createState() => _AlertDialoguesState();
}

class _AlertDialoguesState extends State<AlertDialogues> {
  void _showDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.amber,
          title: Text("Title"),
          content: Text('Content, more info'),
          actions: [
            MaterialButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            MaterialButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[100],
      body: Center(
        child: MaterialButton(
          color: Colors.deepPurple[300],
          onPressed: _showDialog,
          child: Text('ALERT DIALOG', style: TextStyle(fontSize: 30)),
        ),
      ),
    );
  }
}
