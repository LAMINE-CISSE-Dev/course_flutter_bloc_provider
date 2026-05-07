import 'package:flutter/material.dart';

class CountProvider with ChangeNotifier {
  int count = 0;

  void incrementCounter() {
    count++;
    notifyListeners();
  }

    void decrementCounter() {
    count--;
    notifyListeners();
  }

    void resetCounter() {
    count = 0;
    notifyListeners();
  }
}
