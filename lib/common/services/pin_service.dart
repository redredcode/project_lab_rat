import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PinService {
  static const String _pinKey = 'user_pin';
  static const String _pinEnabledKey = 'pin_enabled';

  // Hash the PIN for security
  String _hashPin(String pin) {
    var bytes = utf8.encode(pin);
    var digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Set a new PIN
  Future<bool> setPin(String pin) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final hashedPin = _hashPin(pin);
      await prefs.setString(_pinKey, hashedPin);
      await prefs.setBool(_pinEnabledKey, true);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Validate PIN
  Future<bool> validatePin(String pin) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedPin = prefs.getString(_pinKey);
      if (storedPin == null) return false;

      final hashedPin = _hashPin(pin);
      return hashedPin == storedPin;
    } catch (e) {
      return false;
    }
  }

  // Check if PIN is enabled
  Future<bool> isPinEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_pinEnabledKey) ?? false;
  }

  // Remove PIN
  Future<bool> removePin() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_pinKey);
      await prefs.setBool(_pinEnabledKey, false);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Check if PIN exists
  Future<bool> hasPin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_pinKey);
  }
}
