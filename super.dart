class Animal {
  String name;
  String? type;
  bool hasWing;
  Animal(this.name, [this.type = "water mammal", this.hasWing = false]) {
    // [] ဆိုတာက optional ကိုပြောတာ
    print("Main Animal Class");
  }

  Animal.withWing(this.name, this.type, this.hasWing) {
    if (this.hasWing) {
      print("This animal has wings");
    } else {
      print("This animal has no wings.");
    }
  }

  void checkType(String type) {
    print("Checking Animal type is ${this.type}, $type");
  }
}

class Dog extends Animal {
  Dog(super.name, [super.type = null]) {
    print("Calling Main Animal Class from Dog Class");
    print("${name} is ${this.type}  type");
  }

  @override
  void checkType(String type) {
    super.checkType(type);
    print("Type from Dog is : $type");
  }

  @override
  String toString() => "Dog Class";
}

class Bird extends Animal {
  bool canFLy;
  Bird(name, type, {bool hasWing = false, this.canFLy = false})
    : super.withWing(name, type, hasWing);

  Bird.withWing(name, type, hasWing, this.canFLy)
    : super.withWing(name, type, hasWing);
}

void main() {
  var dog1 = Dog("Aung Net");
  var animal = Animal("AA");
  animal.checkType("BB");
  animal.checkType("CC");
  print("dog1 is $dog1");
  print("animal is $animal.checkType('BB')");

  var bird = Bird.withWing("Parrot", "Ave", true, true);

  print("Bird can is ${bird.name} and that can  ${bird.canFLy}");
}
