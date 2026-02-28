import 'package:flutter/foundation.dart';

class FavoriteProvider extends ChangeNotifier {
  bool isFavorite = false;

  void toggleFavorite() {
    isFavorite = !isFavorite;
    notifyListeners();  
  }
}
