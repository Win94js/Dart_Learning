void main() {
  var alpha1 = <String>{"Alpha Aquarium"};
  Set<String> alpha2 = {"Alpha Aquarium Zone"};

  print(alpha1);
  print(alpha2);

  Set<String> alpha3 = {
    "Neon",
    "Tiger Barb",
    "Molly",
    "Swordtail",
    "Lucky Fish",
    "Parrot",
  };
  print(alpha3);
  alpha3.forEach((fish) {
    if (fish == "Neon") {
      print("Neon Fish Found $fish");
    }
  });

  alpha3.remove("Tiger Barb");
  print("Fish in set are:");
  print(alpha3);
  print("");

  List<String> alpha4 = alpha3.toList();

  print("Fish in Lists are");
  print(alpha4);

  var alpha5 = alpha3.map((fish) => {"mapped $fish"});
  print(alpha5);
}
