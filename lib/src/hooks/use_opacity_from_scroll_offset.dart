import 'dart:math';

import 'package:flutter/material.dart';

import '../../innovasive_flutter_utility.dart';

/// Return opacity when [ScrollController]'s offset is update.
///
/// * [scrollController] is required to observe scroll offset.
/// * [offsetToStartAnimation] offset to make opacity to be `1.0`.
/// * [offsetToEndAnimation] offset to make opacity to be `0.0`.
double useOpacityFromScrollOffset({
  required ScrollController scrollController,
  required double offsetToStartAnimation,
  required double offsetToEndAnimation,
}) {
  final offsetState = useState<double>(0.0);

  useEffect(() {
    scrollController.addListener(() => offsetState.value = scrollController.offset);

    return () {
      scrollController.removeListener(() {});
    };
  }, []);

  final opacity = useMemoized<double>(
    () {
      final value = (offsetState.value - offsetToStartAnimation) / (offsetToEndAnimation - offsetToStartAnimation);
      final opacity = min(max(value, 0), 1);
      return opacity.toDouble();
    },
    [offsetState.value],
  );

  return opacity;
}
