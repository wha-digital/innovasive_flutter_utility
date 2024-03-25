import 'dart:math';

import 'package:flutter/material.dart';

import '../../innovasive_flutter_utility.dart';

/// Return [startColor] and [endColor] when [ScrollController]'s offset is update.
///
/// * [scrollController] is required to observe scroll offset.
/// * [startColor] color to show when [offsetToShowStartColor] is reached.
/// * [endColor] color to show when [offsetToShowEndColor] is reached.
/// * [offsetToShowStartColor] offset to make color to be [startColor].
/// * [offsetToShowEndColor] offset to make color to be [endColor].
Color? useColorLerpFromScrollOffset({
  required ScrollController scrollController,
  required Color startColor,
  required Color endColor,
  required double offsetToShowStartColor,
  required double offsetToShowEndColor,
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
      final value = (offsetState.value - offsetToShowStartColor) / (offsetToShowEndColor - offsetToShowStartColor);
      final opacity = min(max(value, 0), 1);
      return opacity.toDouble();
    },
    [offsetState.value],
  );

  return Color.lerp(startColor, endColor, opacity);
}
