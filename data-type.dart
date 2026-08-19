import 'dart:convert';
import 'dart:ffi';

void main() {
  List<int> var_name1 = []; // Empty growable list (preferred way)

  List<int>? var_name2; //Declaring a list but not initializing

  List<int> var_name3 = List.empty(
    growable: true,
  ); // Another way using List constructor

  List<int> var_name4 = List<int>.filled(5, 0);

  List<int> var_name5 = List<int>.generate(10, (index) => index * 2);

  print("generate: $var_name5");
  print(var_name5[2]);

  Set<int> uniqueNumber = {1, 2, 3, 2, 3, 2, 1, 4, 5};

  uniqueNumber.add(4);
  uniqueNumber.add(6);

  print(uniqueNumber);
  print(uniqueNumber.length);

  List<int> var_number6 = [
    12,
    3,
    2,
    4,
    5,
    6,
    7,
    3,
    4,
    57,
    4,
    24,
    2,
    43,
    2,
    3,
    2,
    4,
    2,
  ];

  List<int> uniqueNumber2 = var_number6.toSet().toList()
    ..sort((a, b) => b.compareTo(a));

  print(uniqueNumber2);

  Set<int> a = {1, 2, 3, 55};
  Set<int> b = {2, 3, 4};

  print((a.union(b))); // ၂ ခု ပေါင်းခြင်း

  print(a.intersection(var_number6.toSet())); // တူရာစုခြင်း

  print(
    a.difference(var_number6.toSet()),
  ); // a ထဲရှိပြီး  var_number6 ထဲ မပါတာ ယူခြင်း

  // ======================================================================================

  // Declaring Empty Map

  Map? mapName;

  Map<String, int>? mapName2;

  var mapName3 = Map();

  Map<String, int> mapName4 = {};

  // Method 1: Using curly braces (preferred way)
  Map<String, String> mapName5 = {
    "First": "Neon Fish",
    "Second": "Angel Fish",
    "Third": "Oscar Fish",
  };

  // Method 2: Using Map constructor
  Map<String, int> mapName6 = Map();
  mapName6["id"] = 1;
  mapName6["id2"] = 2;
  mapName6["id3"] = 3;

  print(mapName6);

  // Method 3: Using 'var' with implicit typing
  var mapName7 = {"A": 10, "B": 20, "C": 30};

  Map<String, dynamic> fishInfo = {
    "Name": "Parrot Fish",
    "Tank Size": "Min 30 gallon",
    "Size": 1,
    "Schooling": true,
  };

  //print(fishInfo.Name)// dot နဲ့ သုံးလို့မရ (Dot) ဟာ Class ရဲ့ Property နဲ့ Method တွေကို ခေါ်တဲ့နေရာမှာသာ သုံးတာ
  print(fishInfo["Name"]);

  var heart = 'Hi Welcome With My Love\u2665';
  var fish = '\u{1F41F}';
  var fish2 = '\u{1F41E}';

  print(heart); // ♥
  print(fish.runes.length); // 🐟
  print(fish2);

  int index = 1;

  for (var rune in heart.runes) {
    print("$index : $rune(${String.fromCharCode(rune)})");
    index++;
  }

  String? name;
  int? age;

  name = "Alpha";
  age = null;

  print(name ?? "Unknown Name");
  print(age ?? "No age.");

  int? length = name.length;
  print(length ?? "No name length");

  int current_price = 1500;
  int current_price2 = 1800;

  int differenceValue = (current_price - current_price2).abs();
  print("ကွာခြားသော ငွေပမာဏမှာ $differenceValue ကျပ်ဖြစ်သည်။");

  var fName = "Win";
  // String lName = "${fName} Thu Aung";
  String lName = "$fName Thu Aung\n";

  print(lName);
  print(fName + "\n" + lName);
}
