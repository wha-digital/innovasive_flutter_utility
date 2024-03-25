import 'package:flutter/material.dart';

class AppLifecycleStateWrapper extends StatefulWidget {
  final Widget child;
  final void Function()? onDetached;
  final void Function()? onInactive;
  final void Function()? onPaused;
  final void Function()? onResumed;

  const AppLifecycleStateWrapper({
    super.key,
    required this.child,
    this.onDetached,
    this.onInactive,
    this.onPaused,
    this.onResumed,
  });

  @override
  State<AppLifecycleStateWrapper> createState() => _AppLifecycleStateWrapperState();
}

class _AppLifecycleStateWrapperState extends State<AppLifecycleStateWrapper> with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.detached) {
      widget.onDetached?.call();
    }

    if (state == AppLifecycleState.inactive) {
      widget.onInactive?.call();
    }

    if (state == AppLifecycleState.paused) {
      widget.onPaused?.call();
    }

    if (state == AppLifecycleState.resumed) {
      widget.onResumed?.call();
    }
  }

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
