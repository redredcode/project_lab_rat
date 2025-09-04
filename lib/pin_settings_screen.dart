import 'package:flutter/material.dart';
import 'package:project_lab_rat/pin_setup_screen.dart';
import 'package:project_lab_rat/pin_verification_screen.dart';

import 'common/services/pin_service.dart';

class PinSettingsScreen extends StatefulWidget {
  const PinSettingsScreen({super.key});

  @override
  State<PinSettingsScreen> createState() => _PinSettingsScreenState();
}

class _PinSettingsScreenState extends State<PinSettingsScreen> {
  final PinService _pinService = PinService();
  bool _pinEnabled = false;

  @override
  void initState() {
    super.initState();
    _loadPinStatus();
  }

  void _loadPinStatus() async {
    bool enabled = await _pinService.isPinEnabled();
    setState(() {
      _pinEnabled = enabled;
    });
  }

  void _setupPin() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const PinSetupScreen(),
      ),
    ).then((_) => _loadPinStatus());
  }

  void _changePin() async {
    // First verify current PIN
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PinVerificationScreen(
          onSuccess: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => const PinSetupScreen(isChanging: true),
              ),
            );
          },
        ),
      ),
    ).then((_) => _loadPinStatus());
  }

  void _removePin() async {
    // First verify current PIN
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PinVerificationScreen(
          onSuccess: () async {
            bool success = await _pinService.removePin();
            Navigator.of(context).pop();

            if (success) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('PIN removed successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
              _loadPinStatus();
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PIN Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        _pinEnabled ? Icons.lock : Icons.lock_open,
                        color: _pinEnabled ? Colors.green : Colors.grey,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'PIN Protection',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _pinEnabled
                        ? 'Your app is protected with a PIN'
                        : 'Set up a PIN to protect your app',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          if (!_pinEnabled)
            ListTile(
              leading: const Icon(Icons.add_circle_outline),
              title: const Text('Set PIN'),
              subtitle: const Text('Create a 4-digit PIN'),
              onTap: _setupPin,
            ),

          if (_pinEnabled) ...[
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Change PIN'),
              subtitle: const Text('Update your current PIN'),
              onTap: _changePin,
            ),
            ListTile(
              leading: const Icon(Icons.remove_circle_outline),
              title: const Text('Remove PIN'),
              subtitle: const Text('Disable PIN protection'),
              onTap: _removePin,
            ),
          ],
        ],
      ),
    );
  }
}