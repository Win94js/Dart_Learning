abstract class Product {
  String name;
  Product(this.name);
}

mixin DiscountTable {
  double getDiscountPrice(double orgPrice) {
    return orgPrice * 0.10;
  }
}

abstract class DatabaseStoreable {
  void saveToDatabase();
}

class AquariumTank extends Product
    with DiscountTable
    implements DatabaseStoreable {
  double originalPrice;

  AquariumTank(String name, this.originalPrice) : super(name);

  @override
  void saveToDatabase() {
    // TODO: implement saveToDatabase
    print("Product $name  save to database");
  }
}

void main() {
  var aquaTank = AquariumTank("Planted Tank", 500000);

  print("My Aquarium Tank name is : ${aquaTank.name}");
  print(
    "Discount price is : ${aquaTank.getDiscountPrice(aquaTank.originalPrice)}",
  );

  aquaTank.saveToDatabase();
}
