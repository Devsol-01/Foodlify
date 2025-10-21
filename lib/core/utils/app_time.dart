abstract class Time {
  DateTime now();
  int nowMs() => now().millisecondsSinceEpoch;
}
