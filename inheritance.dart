class Animal {
  String name;
  Animal(this.name);

  get animalName {
    return this.name;
  }

  void eat() => print("$name is eating");
}

mixin Swimmer {
  void swim2() => print("Swimming....");
}

mixin PriceTag {
  double taxRate = 1.05;

  void showTag(double basicPrice) {
    print("Total price ${basicPrice * taxRate} Ks");
  }
}

class Fish extends Animal with Swimmer, PriceTag {
  String name;
  String tankType;
  Fish(this.name, this.tankType) : super(name);

  void swim() => print("$name is swimming in the tank type $tankType");
}

class FilterPump with PriceTag {
  String model = "Alpha Pro Filter";
}

void main() {
  var pet1 = Animal("Cow");

  var pet2 = Fish("Neon Tetra", "Planted Tank");
  pet2.swim();
  pet2.showTag(250000);

  pet1.eat();
  print(pet2.animalName);
  pet2.swim2();

  var productPrice = FilterPump();
  productPrice.showTag(30000);
}
