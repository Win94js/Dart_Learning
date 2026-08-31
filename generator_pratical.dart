Iterable alphaAquarium(int numbers) sync* {
  int alpha = numbers;
  while (alpha >= 0) {
    if (alpha % 2 == 0) {
      yield alpha;
    }
    alpha--;
  }
}

Stream alphaAquariumZone2(int number) async* {
  int alpha = 0;
  while (alpha <= number) yield alpha++;
}

void main() {
  print("-------------Welcome To Alpha Aquarium Zone-------------");
  print(
    "Dart Synchronous Generator Example For Printing Even Numbers From 10 In Reverse Order:",
  );
  alphaAquarium(10).forEach(print);

  print("======================================");

  print(
    "Dart Asynchronous Generator Example For Printing Numbers Less Than 10:",
  );
  alphaAquariumZone2(10).forEach(print);
}
