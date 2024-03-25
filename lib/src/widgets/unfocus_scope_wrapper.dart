import 'package:flutter/material.dart';

class UnfocusScopeWrapper extends StatelessWidget {
  final Widget child;
  final void Function()? onUnfocused;

  const UnfocusScopeWrapper({
    super.key,
    required this.child,
    this.onUnfocused,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        onUnfocused?.call();
      },
      child: child,
    );
  }
}
