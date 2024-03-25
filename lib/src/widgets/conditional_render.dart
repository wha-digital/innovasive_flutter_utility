import 'package:flutter/material.dart';

class ConditionalRender {
  ConditionalRender._();

  /// Run `widget()` if condition `true`
  ///
  /// return `null` if condition `false`
  ///
  static T? nullable<T>({
    required bool condition,
    required T Function() widget,
  }) {
    if (condition) {
      return widget();
    } else {
      return null;
    }
  }

  /// Run `widget()` if condition `true`
  ///
  /// return `const SizedBox.shrink()` if condition `false`
  ///
  static Widget showIf({
    required bool condition,
    required Widget Function() widget,
  }) {
    if (condition) {
      return widget();
    } else {
      return const SizedBox.shrink();
    }
  }

  /// Run `widget()` if condition `true`
  ///
  /// Run `fallback()` if condition `false`
  ///
  static T single<T>({
    required bool condition,
    required T Function() widget,
    required T Function() fallback,
  }) {
    if (condition) {
      return widget();
    } else {
      return fallback();
    }
  }

  /// Run `widget()` if condition `true`
  ///
  /// Run `fallback()` if condition `false`
  ///
  static List<T> list<T>({
    required bool condition,
    required List<T> Function() widget,
    required List<T> Function() fallback,
  }) {
    if (condition) {
      return widget();
    } else {
      return fallback();
    }
  }

  /// Run function in case that have key match `value`
  ///
  /// Run `fallback()` if `value` don't match any case keys
  ///
  static D switchSingle<T, D>({
    required T value,
    required Map<T, D Function()> cases,
    required D Function() fallback,
  }) {
    final widget = cases[value];

    if (widget != null) {
      return widget();
    } else {
      return fallback();
    }
  }

  /// Run function in case that have key match `value`
  ///
  /// Run `fallback()` if `value` don't match any case keys
  ///
  static List<D> switchList<T, D>({
    required T value,
    required Map<T, List<D> Function()> cases,
    required List<D> Function() fallback,
  }) {
    final widget = cases[value];

    if (widget != null) {
      return widget();
    } else {
      return fallback();
    }
  }
}
