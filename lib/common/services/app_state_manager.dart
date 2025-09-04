import 'package:flutter/material.dart';

class AppStateManager extends ChangeNotifier {
  bool _isAuthenticated = false;
  bool _appInBackground = false;
  DateTime? _backgroundTime;

  bool get isAuthenticated => _isAuthenticated;
  bool get requiresAuth => _appInBackground || !_isAuthenticated;

  void authenticate() {
    _isAuthenticated = true;
    _appInBackground = false;
    _backgroundTime = null;
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    notifyListeners();
  }

  void appWentToBackground() {
    _appInBackground = true;
    _backgroundTime = DateTime.now();
    notifyListeners();
  }

  void appResumed() {
    // Require re-authentication when app resumes
    if (_appInBackground) {
      _isAuthenticated = false;
      _appInBackground = false;
    }
    notifyListeners();
  }
}
