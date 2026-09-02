void main() {
  String alpha = "Welcome to Alpha Aquarium";
  String result = alpha.replaceAll("Alpha Aquarium", "Alpha Aquarium Zone");
  print("Original is : $alpha");
  print("Result is : $result");
  String result2 = alpha
      .replaceAll("Welcome", "Welcome!")
      .replaceAll("!", " :)").replaceAll("Aquarium", "Aquarium Zone");

  print("Result 2 is : $result2");
}