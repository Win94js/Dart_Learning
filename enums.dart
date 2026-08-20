import 'dart:async';

enum OrderStatus { pending, processing, shipped, delivered, cancelled }

enum TankType {
  freshWater(label: "Fresh Water Aquarium", minGallon: 30),
  marineWater(label: "Marine Water Aquarium", minGallon: 100),
  planted(label: "Planted Tank", minGallon: 20);

  final String label;
  final int minGallon;

  const TankType({required this.label, required this.minGallon});

  bool isBigTank() => minGallon >= 100;
}

void main() {
  OrderStatus currentStatus = OrderStatus.processing;
  switch (currentStatus) {
    case OrderStatus.pending:
      print("Order is pending");
      break;
    case OrderStatus.processing:
      print("Order is processing");
      break;
    case OrderStatus.shipped:
      print("Order is shipping.");
      break;
    case OrderStatus.delivered:
      print("Order is delivered");
      break;
    case OrderStatus.cancelled:
      print("Order is cancelled");
      break;
  }
  TankType myTank = TankType.marineWater;

  print(myTank.label);
  print(myTank.minGallon);
  print(myTank.isBigTank());

  OrderStatus status2 = OrderStatus.values.byName("delivered");
  print(status2 == OrderStatus.delivered);
  print(status2.name.toUpperCase());
}
