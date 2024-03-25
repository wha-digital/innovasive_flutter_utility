import 'package:flutter/material.dart';

extension BuildContextX on BuildContext {
  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;

  double get paddingLeft => MediaQuery.paddingOf(this).left;
  double get paddingTop => MediaQuery.paddingOf(this).top;
  double get paddingRight => MediaQuery.paddingOf(this).right;
  double get paddingBottom => MediaQuery.paddingOf(this).bottom;
}
