class Product {
  String _productName;
  double _price;
  Product({required String name, required double price})
    : _productName = name,
      _price = price;

  String get name {
    return _productName;
  }

  void set name(String value) {
    if (value.trim().isEmpty) {
      throw ArgumentError("Please add a correct name.");
    }
    _productName = value;
  }

  double get price => _price;

  double get tax => _price * 1.05;

  set price(double value) {
    if (value <= 0) {
      print("Price must be greater than  zero.");
    } else {
      _price = value;
    }
  }
}

void main() {
  var item1 = Product(name: "Planted Tank Aquarium", price: 500000);
  print(item1.name);
  print(item1.price);
  print(item1.tax);

  item1.name = "Cichilid Tank";
  item1.price = 0;
  print(item1.price);
  item1.price = 550000;
  print(item1.name);
  print(item1.price);
}
