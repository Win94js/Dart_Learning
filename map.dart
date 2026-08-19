class Fish {
  final int? id;
  final String? name;

  Fish(this.id, this.name);

  @override
  bool operator ==(Object other) => other is Fish && other.id == id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => "Fish(id: $id, name: $name)";
}

void main() {
  var alpha = {"Name1": "Neon", "Name2": "Parrot", "Name3": "Molly"};

  print(alpha);

  print(alpha["Name1"]);
  print(alpha[0]); // null

  alpha["Name4"] = "Swordtail";

  print(alpha);

  var alpha2 = new Map();
  alpha2[0] = "apple";
  alpha2[1] = "orange";
  alpha2[2] = "banana";

  print(alpha2);

  Set<int> numbers = {1, 2, 3, 4, 5, 6, 7, 8, 9};
  Set<String> fishes = {
    "neon",
    "oscar",
    "parrot",
    "swordtail",
    "angel",
    "arowana",
  };
  numbers.retainWhere((n) => n.isOdd);
  numbers.removeWhere((n) => n.isEven);

  print(numbers);

  Set<Fish> tank = {Fish(1, "Neon"), Fish(2, "Oscar")};

  Fish? found = tank.lookup(Fish(1, "Unknown"));

  print(found);
  print(tank.lookup(Fish(99, "Neon")));
  print(fishes.lookup("neon"));
}
