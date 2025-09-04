import 'package:flutter/material.dart';

import 'common/services/pin_service.dart';
import 'common/widgets/pin_input_widget.dart';

class PinVerificationScreen extends StatefulWidget {
  final VoidCallback onSuccess;

  const PinVerificationScreen({super.key, required this.onSuccess});

  @override
  State<PinVerificationScreen> createState() => _PinVerificationScreenState();
}

class _PinVerificationScreenState extends State<PinVerificationScreen> {
  final PinService _pinService = PinService();
  int _attempts = 0;
  static const int _maxAttempts = 5;

  void _handlePinEntered(String pin) async {
    bool isValid = await _pinService.validatePin(pin);

    if (isValid) {
      widget.onSuccess();
    } else {
      setState(() {
        _attempts++;
      });

      if (_attempts >= _maxAttempts) {
        // Too many failed attempts - you might want to implement a lockout
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Too many failed attempts. Please try again later.'),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Incorrect PIN. ${_maxAttempts - _attempts} attempts remaining.'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PinInputWidget(
      title: 'Enter PIN',
      subtitle: 'Enter your PIN to continue',
      onPinEntered: _handlePinEntered,
    );
  }
}