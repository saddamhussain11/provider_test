import 'package:flutter/material.dart';

class OpacityProvider with ChangeNotifier {
  double _opacity = 0.1;

  double get opacty => _opacity;

  void changeopacity(double val) {
    _opacity = val;
    notifyListeners();
  }
}
