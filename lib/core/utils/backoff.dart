class ExponentialBackoff {
  final Duration base;
  final double factor;
  final Duration max;

  const ExponentialBackoff({
    this.base = const Duration(milliseconds: 500),
    this.factor = 2.0,
    this.max = const Duration(seconds: 30),
  });

  Duration attempt(int n) {
    final millis = (base.inMilliseconds * MathHelper.pow(factor, n - 1))
        .toInt();
    final d = Duration(milliseconds: millis);
    return d > max ? max : d;
  }
}

class MathHelper {
  static double pow(double a, int b) {
    double r = 1;
    for (int i = 0; i < b; i++) {
      r *= a;
    }
    return r;
  }
}
