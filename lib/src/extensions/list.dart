extension ListX on List {
  /// Example:
  /// ```dart
  /// [1, 2, 3].toggle(3); // [1, 2]
  ///
  /// [1, 2, 3, 3].toggle(3); // [1, 2, 3] Only first removed.
  ///
  /// [1, 2].toggle(3); // [1, 2, 3]
  /// ```
  void toggle<E>(E element) {
    if (contains(element)) {
      remove(element);
    } else {
      add(element);
    }
  }
}
