import 'package:flutter/material.dart';

import 'common/services/pin_service.dart';
import 'common/widgets/pin_input_widget.dart';

class PinSetupScreen extends StatefulWidget {
  final bool isChanging;

  const PinSetupScreen({super.key, this.isChanging = false});

  @override
  State<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends State<PinSetupScreen> {
  final PinService _pinService = PinService();
  String? _firstPin;
  bool _isConfirming = false;

  void _handlePinEntered(String pin) async {
    if (!_isConfirming) {
      // First PIN entry
      setState(() {
        _firstPin = pin;
        _isConfirming = true;
      });
    } else {
      // Confirmation PIN entry
      if (_firstPin == pin) {
        // PINs match, save it
        bool success = await _pinService.setPin(pin);
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(widget.isChanging
                  ? 'PIN changed successfully!'
                  : 'PIN set successfully!'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context).pop();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to set PIN. Please try again.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        // PINs don't match
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('PINs do not match. Please try again.'),
            backgroundColor: Colors.orange,
          ),
        );
        setState(() {
          _firstPin = null;
          _isConfirming = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PinInputWidget(
      title: widget.isChanging ? 'Change PIN' : 'Set PIN',
      subtitle: _isConfirming
          ? 'Confirm your PIN'
          : 'Enter a 4-digit PIN',
      onPinEntered: _handlePinEntered,
    );
  }
}