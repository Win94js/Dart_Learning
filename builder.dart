class Burger {
  final bool hasCheese;
  final bool hasBeacon;
  Burger(this.hasBeacon, this.hasCheese);
}

class BurgerBuilder {
  bool _hasCheese = false;
  bool _hasBeacon = false;

  BurgerBuilder addCheese() {
    _hasCheese = true;
    return this;
  }

  BurgerBuilder addBeacon() {
    _hasBeacon = true;
    return this;
  }

  Burger build() {
    return Burger(_hasBeacon, _hasBeacon);
  }
}

class AquariumTank {
  final String tankSize;
  final bool hasFilter;
  final bool hasLedLight;
  final String gravelType;

  AquariumTank(
    this.tankSize,
    this.hasFilter,
    this.hasLedLight,
    this.gravelType,
  );

  void printOrder() {
    print("--- Your Alpha Aquarium Order ---");
    print("Size: $tankSize");
    print("Filter: ${hasFilter ? 'Included' : 'None'}");
    print("LED Light: ${hasLedLight ? 'Included' : 'None'}");
    print("Gravel: $gravelType\n");
  }
}

class AquariumBuilder {
  String _tank_size = "Standard 10 Gallon";
  bool _hasFilter = false;
  bool _hasLedLight = false;
  String _gravelType = "No Gravel";

  AquariumBuilder setTankSize(String size) {
    _tank_size = size;
    return this;
  }

  AquariumBuilder setFilter() {
    _hasFilter = true;
    return this;
  }

  AquariumBuilder setLedLight() {
    _hasLedLight = true;
    return this;
  }

  AquariumBuilder setGravelType(String type) {
    _gravelType = type;
    return this;
  }

  AquariumTank build() {
    return AquariumTank(_tank_size, _hasFilter, _hasLedLight, _gravelType);
  }
}

void main() {
  var burger = BurgerBuilder();
  Burger myLunch = burger
      .addBeacon()
      .addCheese()
      .addBeacon()
      .addCheese()
      .build();

  print(myLunch.hasCheese);

  var basicBuilder = AquariumBuilder();
  AquariumTank basicTank = basicBuilder
      .setFilter()
      .setTankSize("50 Gallon")
      .build();
  basicTank.printOrder();

  var proBuilder = AquariumBuilder();
  AquariumTank proTank = proBuilder
      .setFilter()
      .setLedLight()
      .setTankSize("100 Gallon")
      .setGravelType("Red Sand")
      .build();

  proTank.printOrder();
}
