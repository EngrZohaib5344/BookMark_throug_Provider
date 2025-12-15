import 'package:flutter/foundation.dart';

class FavoriteProvider with ChangeNotifier {
  List<int> selectedItems = [];
  List<int> get getSelectedItems => selectedItems;
  void onTap(int value) {
    if (selectedItems.contains(value)) {
      selectedItems.remove(value);
    } else {
      selectedItems.add(value);
    }
    notifyListeners();
  }
}
