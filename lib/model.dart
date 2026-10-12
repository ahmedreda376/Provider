import 'package:flutter/material.dart';

class Model extends ChangeNotifier {
  String name = 'Welcome';

  void changeName() {
    name = 'Ahmed';
    notifyListeners();
  }
}
