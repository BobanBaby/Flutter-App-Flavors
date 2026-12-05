/// Supported application build flavors.
enum Flavor {
  dev,
  prod;

  /// Parses a flavor string (e.g. from `--dart-define=FLAVOR=dev`).
  static Flavor fromString(String value) {
    return Flavor.values.firstWhere(
      (f) => f.name == value.toLowerCase(),
      orElse: () => throw ArgumentError.value(
        value,
        'FLAVOR',
        'Unsupported flavor. Expected one of: ${Flavor.values.map((e) => e.name).join(', ')}',
      ),
    );
  }
}
