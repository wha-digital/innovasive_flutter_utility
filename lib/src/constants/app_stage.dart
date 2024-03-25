enum AppStage {
  dev,
  e2e,
  beta,
  uat,
  prod;

  @override
  String toString() {
    return name;
  }
}
