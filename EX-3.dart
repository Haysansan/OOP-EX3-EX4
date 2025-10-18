class CustomDuration {
  final int _milliseconds;

  const CustomDuration._(this._milliseconds);

  factory CustomDuration.fromHours(int hours) {
    if (hours < 0) throw Exception("Hours must be >= 0");
    return CustomDuration._(hours * 60 * 60 * 1000);
  }

  factory CustomDuration.fromMinutes(int minutes) {
    if (minutes < 0) throw Exception("Minutes must be >= 0");
    return CustomDuration._(minutes * 60 * 1000);
  }

  factory CustomDuration.fromSeconds(int seconds) {
    if (seconds < 0) throw Exception("Seconds must be >= 0");
    return CustomDuration._(seconds * 1000);
  }

  int get inMilliseconds => _milliseconds;
  int get inSeconds => _milliseconds ~/ 1000;
  int get inMinutes => _milliseconds ~/ (60 * 1000);
  int get inHours => _milliseconds ~/ (60 * 60 * 1000);

  bool operator >(CustomDuration other) => _milliseconds > other._milliseconds;

  CustomDuration operator +(CustomDuration other) {
    return CustomDuration._(_milliseconds + other._milliseconds);
  }

  CustomDuration operator -(CustomDuration other) {
    final result = _milliseconds - other._milliseconds;
    if (result < 0) throw Exception("Resulting duration cannot be negative");
    return CustomDuration._(result);
  }

  @override
  String toString() {
    final h = inHours;
    final m = inMinutes % 60;
    final s = inSeconds % 60;
    return "${h}h ${m}m ${s}s";
  }
}

main() {
  var d1 = CustomDuration.fromHours(2);
  var d2 = CustomDuration.fromMinutes(90);
  var d3 = CustomDuration.fromSeconds(30);

  print("d1: $d1");
  print("d2: $d2");
  print("d3: $d3");

  print("d1 > d2: ${d1 > d2}");

  var sum = d1 + d2 + d3;
  print("sum: $sum");

  var diff = d1 - d3;
  print("diff: $diff");
}
