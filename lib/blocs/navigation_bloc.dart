import 'package:flutter/material.dart';

class NavigationBloc extends ChangeNotifier {
  int selectedIndex = 0;
  bool isDisposed = false;

  void onTapNavItem(int index) {
    selectedIndex = index;
    _notifySafely();
  }

  void _notifySafely() {
    if (!isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    isDisposed = true;
    super.dispose();
  }
}
