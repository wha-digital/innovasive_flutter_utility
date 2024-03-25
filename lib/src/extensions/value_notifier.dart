import 'package:flutter/material.dart';

extension ValueNotifierListX<T> on ValueNotifier<List<T>> {
  void add(T value) {
    this.value = this.value.toList()..add(value);
  }

  void addAll(List<T> values) {
    value = value.toList()..addAll(values);
  }

  void remove(T value) {
    this.value = this.value.toList()..remove(value);
  }

  void removeAt(int index) {
    value = value.toList()..removeAt(index);
  }

  void removeWhere(bool Function(T) test) {
    value = value.toList()..removeWhere(test);
  }

  void distinct() {
    value = value.toSet().toList();
  }

  void toggle(T value) {
    if (this.value.contains(value)) {
      remove(value);
    } else {
      add(value);
    }
  }

  void clear() {
    value = value.toList()..clear();
  }

  void join([String separator = ""]) {
    value = value.toList()..join(separator);
  }
}
