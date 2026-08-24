class Animal {
  String name;
  Animal(this.name);

  get animalName {
    return this.name;
  }

  void eat() => print("$name is eating");
}

class Fish extends Animal {
  String tankType;
  Fish(String name, this.tankType) : super(name);

  void swim() => print("$name is swimming in the tank type $tankType");
}

void main() {
  var pet1 = Animal("Cow");

  var pet2 = Fish("Neon Tetra", "Planted Tank");

  pet1.eat();
  print(pet2.animalName);
  pet2.swim();
}
