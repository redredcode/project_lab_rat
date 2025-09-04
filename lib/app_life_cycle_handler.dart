import 'package:flutter/material.dart';

import 'common/services/app_state_manager.dart';

class AppLifecycleHandler extends StatefulWidget {
  final Widget child;
  final AppStateManager appStateManager;

  const AppLifecycleHandler({
    super.key,
    required this.child,
    required this.appStateManager,
  });

  @override
  State<AppLifecycleHandler> createState() => _AppLifecycleHandlerState();
}

class _AppLifecycleHandlerState extends State<AppLifecycleHandler>
    with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
        widget.appStateManager.appWentToBackground();
        break;
      case AppLifecycleState.resumed:
        widget.appStateManager.appResumed();
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}