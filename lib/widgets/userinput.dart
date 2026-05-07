import 'package:flutter/material.dart';

class Userinput extends StatefulWidget {
  const Userinput({super.key});

  @override
  State<Userinput> createState() => _UserinputState();
}

class _UserinputState extends State<Userinput> {
  final _textController = TextEditingController();

  String userPost = "";

  void _value() {
    setState(() {
       userPost = _textController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Center(
                child: Container(
                  color: Colors.deepPurple[200],
                  child: Text(userPost, style: TextStyle(fontSize: 35, color: Colors.white),),
                ),
              ),
            ),
            TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: 'What\'s on your mind?',
                border: OutlineInputBorder(),
                suffixIcon: IconButton(
                  onPressed: () {
                    _textController.clear();
                  },
                  icon: Icon(Icons.clear),
                ),
              ),
            ),
            SizedBox(height: 10),
            MaterialButton(
              color: Colors.deepPurple[300],
              onPressed: _value,
              child: Text('Enter'),
            ),
          ],
        ),
      ),
    );
  }
}
