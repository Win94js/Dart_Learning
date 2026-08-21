import 'dart:math';

void main() {
  var coffee = ['ice', "green", "americano", "lemon"];

  var coffee2 = [];

  print(coffee2.isEmpty);
  print(coffee.isNotEmpty);

  var toUpperCase = coffee.map((coffee) => coffee.toUpperCase()).toList();
  toUpperCase.forEach(print);

  var deCaffine = (String coffee) => coffee == "lemon";
  print("to upper case: $toUpperCase");
  print(coffee.any(deCaffine));
  print(coffee.every(deCaffine));

  // map() နှင့် where() တို့သည် List အစစ်ကို ပြန်မပေးဘဲ Iterable (Lazy evaluation) ကိုသာ ပြန်ပေးပါသည်။ ထို့ကြောင့် Variable ထဲ ထည့်သိမ်းလိုလျှင် သို့မဟုတ် UI ပေါ် တင်လိုလျှင် .toList() ကို အမြဲ ကပ်ခေါ်ပေးရပါသည်-
  // List<String> upperList = coffee.map((c) => c.toUpperCase()).toList();

  var startWith = coffee.firstWhere(
    (c) => c.startsWith("i"),
    orElse: () => "Not Found",
  );
  print("startWith is $startWith");

  var longName = coffee.where((c) => c.length > 3).toList();
  print('Long Name is :$longName');

  var hasIce = coffee.contains("ice");
  print("has ice : $hasIce");

  var price = [3500, 3500, 3500, 3500, 17000, 10000];

  int total = price.fold(0, (sum, item) => sum + item);
  print("Total value is : $total");

  var page1 = price.take(4).toList();
  var page2 = price.skip(4).take(3).toList();

  print("Page 1 is : $page1");
  print("Page 2 is : $page2");

  var items = ['ice', 'green', 'americano', 'lemon'];
  // items.sort((a, b) => b - a); // for int
  items.sort((a, b) => b.compareTo(a));
  ;
  print("Items : $items");

  bool isLoggedIn = true;
  var extraMenu = ["ice-cream", "bubble-tea"];

  var finalMenu = [
    "ice",
    "lemon",
    if (isLoggedIn)  ...extraMenu,
  
  ];

  print("finalMenu : $finalMenu");
  
}
