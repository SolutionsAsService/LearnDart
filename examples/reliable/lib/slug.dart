/// Turns a title into a URL-friendly slug.
String slugify(String title) {
  final lower = title.trim().toLowerCase();
  final dashed = lower.replaceAll(RegExp(r'[^a-z0-9]+'), '-');
  return dashed.replaceAll(RegExp(r'^-+|-+$'), '');
}

/// Returns the average of [values]; throws [ArgumentError] when empty.
double average(List<num> values) {
  if (values.isEmpty) {
    throw ArgumentError.value(values, 'values', 'must not be empty');
  }
  return values.reduce((a, b) => a + b) / values.length;
}
