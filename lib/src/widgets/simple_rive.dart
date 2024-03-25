import 'dart:async';

import 'package:flutter/material.dart';

import '../../innovasive_flutter_utility.dart';

enum SimpleRiveMode {
  idle,
  play,
  loop,
}

class SimpleRive extends StatefulWidget {
  final String src;
  final double? width;
  final double? height;
  final Alignment? alignment;
  final Widget? errorBuilder;
  final BoxFit fit;
  final Widget? placeHolder;
  final SimpleRiveMode mode;

  final String _src;

  const SimpleRive.asset({
    super.key,
    required this.src,
    this.width,
    this.height,
    this.alignment,
    this.errorBuilder,
    this.fit = BoxFit.cover,
    this.placeHolder,
    this.mode = SimpleRiveMode.loop,
  }) : _src = 'asset';

  const SimpleRive.network({
    super.key,
    required this.src,
    this.width,
    this.height,
    this.alignment,
    this.errorBuilder,
    this.fit = BoxFit.cover,
    this.placeHolder,
    this.mode = SimpleRiveMode.loop,
  }) : _src = 'network';

  @override
  State<SimpleRive> createState() => _SimpleRiveState();
}

class _SimpleRiveState extends State<SimpleRive> {
  late final RiveAnimationController playController;
  late final RiveAnimationController idleController;
  late final RiveAnimationController loopController;

  Future<RiveFile?> loadRiveFile = Future.value(null);

  @override
  void initState() {
    super.initState();
    playController = SimpleAnimation(SimpleRiveMode.play.name);
    idleController = SimpleAnimation(SimpleRiveMode.idle.name);
    loopController = SimpleAnimation(SimpleRiveMode.loop.name);
    loadRiveFile = getRiveFile();
  }

  @override
  void dispose() {
    super.dispose();
    playController.dispose();
    idleController.dispose();
    loopController.dispose();
  }

  Future<RiveFile?> getRiveFile() async {
    if (widget._src == 'network') {
      try {
        if (widget.src.isEmpty || !Uri.parse(widget.src).isAbsolute) return null;

        RiveFile networkFile = await RiveFile.network(widget.src);
        return networkFile;
      } on Exception {
        return null;
      }
    }

    if (widget._src == 'asset') {
      try {
        return await RiveFile.asset(widget.src);
      } on Exception {
        return null;
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final Widget placeHolder = widget.placeHolder ??
        FadeWidget(
          child: SizedBox(
            width: widget.width,
            height: widget.height,
          ),
        );

    Widget riveAnimationMode(RiveFile file, List<RiveAnimationController<dynamic>> controller) {
      return RiveAnimation.direct(
        file,
        alignment: widget.alignment,
        fit: widget.fit,
        controllers: controller,
        placeHolder: placeHolder,
      );
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: FutureBuilder<RiveFile?>(
        future: loadRiveFile,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return placeHolder;

          if (snapshot.connectionState == ConnectionState.done && snapshot.data != null) {
            return ConditionalRender.switchSingle(
              value: widget.mode,
              cases: {
                SimpleRiveMode.idle: () => riveAnimationMode(snapshot.data!, [idleController]),
                SimpleRiveMode.play: () => riveAnimationMode(snapshot.data!, [playController]),
                SimpleRiveMode.loop: () => riveAnimationMode(snapshot.data!, [loopController]),
              },
              fallback: () => riveAnimationMode(snapshot.data!, []),
            );
          }

          return widget.errorBuilder ?? const SizedBox.shrink();
        },
      ),
    );
  }
}
