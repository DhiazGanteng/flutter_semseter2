abstract class KalkulatorEvent {}

class HitungEvent extends KalkulatorEvent {
  final double a;
  final double b;
  final String operator;

  HitungEvent(this.a, this.b, this.operator);
}

class ResetEvent extends KalkulatorEvent {}