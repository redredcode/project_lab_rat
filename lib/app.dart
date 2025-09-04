import 'package:flutter/material.dart';

import 'app_life_cycle_handler.dart';
import 'common/services/app_state_manager.dart';
import 'common/wrapper/auth_wrapper.dart';

class MyApp extends StatelessWidget {
  final AppStateManager appStateManager = AppStateManager();

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PIN Protected App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: AppLifecycleHandler(
        appStateManager: appStateManager,
        child: AuthWrapper(appStateManager: appStateManager),
      ),
    );
  }
}