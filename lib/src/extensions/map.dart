extension MapX on Map {
  Map<String, dynamic> removeEmpty() {
    var newParams = <String, dynamic>{...this};

    newParams.removeWhere((dynamic key, dynamic value) {
      if (key == null) return true;
      if (value == null) return true;
      if (value == '') return true;
      if (value is List && value.isEmpty) return true;
      return false;
    });

    return newParams;
  }
}
