
import 'package:flutter/material.dart';

class SizeSelectionProvider with ChangeNotifier {
  int selectedIndex = -1;


  void selectSize(int index) {
    selectedIndex = index;
    notifyListeners();
  }
  bool isSelected(int index) => selectedIndex == index;

}