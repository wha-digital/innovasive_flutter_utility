import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BaseShimmer extends StatelessWidget {
  final Color baseColor;
  final Color highlightColor;
  final Duration period;
  final BorderRadiusGeometry? borderRadius;
  final Widget? child;
  final double? width;
  final double? height;

  const BaseShimmer({
    super.key,
    this.baseColor = const Color.fromRGBO(225, 225, 225, 1),
    this.highlightColor = const Color.fromRGBO(255, 255, 255, 1),
    this.period = const Duration(milliseconds: 1500),
    this.borderRadius,
    this.child,
    this.width = 100,
    this.height = 100,
  });

  @override
  Widget build(BuildContext context) {
    if (child != null) {
      return Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
        period: period,
        child: child!,
      );
    }

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      period: period,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}
