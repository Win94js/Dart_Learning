void main() {
  int num = 103;
  double price = 23.6;
  dynamic noAns = "no answer";
  bool isValid = false;

  String str1 = "0", str2 = "Alpha Aquarium Zone";

  final String name;

  const bool a = false;

  int? checkNull;

  print(num);
  print(price);
  print(num * price);
  print(str1 + " " + str2);
  print(noAns);
  if (num > price) {
    noAns = num * price;
    isValid = true;
    name = str2 + " " + str1;
    checkNull = null;
  } else {
    name = "now";
  }
  print(isValid);
  print(noAns);
  print("name is : $name");
  print("const a value is : $a");
  print(checkNull);
}
