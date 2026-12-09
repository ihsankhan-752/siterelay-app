import 'package:flutter/foundation.dart';

/// Coordinates bottom navigation tab selection across the main app shell.
class NavigationController extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setTab(int index) {
    if (index == _currentIndex || index < 0 || index > 3) return;
    _currentIndex = index;
    notifyListeners();
  }
}
