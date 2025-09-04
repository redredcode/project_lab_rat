import 'package:flutter/material.dart';

import '../../home_page.dart';
import '../../pin_verification_screen.dart';
import '../services/app_state_manager.dart';
import '../services/pin_service.dart';

class AuthWrapper extends StatefulWidget {
  final AppStateManager appStateManager;

  const AuthWrapper({super.key, required this.appStateManager});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  final PinService _pinService = PinService();
  bool _isLoading = true;
  bool _pinRequired = false;

  @override
  void initState() {
    super.initState();
    _checkPinStatus();
    widget.appStateManager.addListener(_onAppStateChanged);
  }

  @override
  void dispose() {
    widget.appStateManager.removeListener(_onAppStateChanged);
    super.dispose();
  }

  void _onAppStateChanged() {
    _checkPinStatus();
  }

  void _checkPinStatus() async {
    bool pinEnabled = await _pinService.isPinEnabled();
    bool requiresAuth = widget.appStateManager.requiresAuth;

    setState(() {
      _pinRequired = pinEnabled && requiresAuth;
      _isLoading = false;
    });
  }

  void _onAuthSuccess() {
    widget.appStateManager.authenticate();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_pinRequired) {
      return PinVerificationScreen(onSuccess: _onAuthSuccess);
    }

    return const HomeScreen();
  }
}