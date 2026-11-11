// Dart OOP practice only — not used by the app UI.

/// Abstract base type: cannot be instantiated directly.
abstract class Vehicle {
  final int wheelsNum;

  Vehicle({required this.wheelsNum});
}

class Car extends Vehicle {
  final String carType;

  // super(...) forwards wheelsNum to Vehicle's constructor.
  // ignore: use_super_parameters
  Car({required this.carType, required int wheelsNum})
      : super(wheelsNum: wheelsNum);

  @override
  String toString() => 'Car(type: $carType, wheels: $wheelsNum)';
}

void demoOop() {
  final car = Car(carType: 'sedan', wheelsNum: 4);
  // ignore: avoid_print
  print(car);
}
