import 'package:flutter/material.dart';

class FavoriteProvider with ChangeNotifier {
  List<int> _selecteditem = [];

  List<int> get selecteditemlist => _selecteditem;

  void additem(int value) {
    _selecteditem.add(value);
    notifyListeners();
  }

  void removeitem(int value) {
    _selecteditem.remove(value);
    notifyListeners();
  }
}
