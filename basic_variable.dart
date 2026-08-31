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

  late final String userId;

  // ၁။ late ဖြစ်၍ တန်ဖိုးကို ချက်ချင်းမပေးဘဲ အောက်ရောက်မှ ထည့်ပေးလိုက်သည်
  userId = "USER_001";

  // ၂။ သို့သော် final ဖြစ်သွားသည့်အတွက် နောက်တစ်ကြိမ် ပြန်ပြင်ခွင့် လုံးဝ မရှိတော့ပါ
  // userId = "USER_002"; // ❌ Error တက်ပါမည်

  late dynamic myData;

  myData = "Hello"; // late ဖြစ်၍ နောက်မှ စာသား ထည့်လိုက်သည် (လက်ခံသည်)
  myData = 123; // dynamic ဖြစ်၍ စာသားမှ ဂဏန်းသို့ ထပ်ပြောင်းလိုက်သည် (လက်ခံသည်)

  var list = <int>[];

}

void printInt(List<int> a) => print(a);
