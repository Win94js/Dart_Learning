void main() {
  List<String> alpha = ["one", "two", "three", "four", "six"];
  var withoutCompare = List.from(alpha)..sort();

  alpha.sort((a, b) => b.length.compareTo(a.length));
  print("with compare sort : $alpha");
  print("without compare sort: $withoutCompare");

  //   လုပ်ငန်းခွင်မှာ Cascade Operator (..) ကို ဘယ်လိုသုံးလဲ?
  // Flutter နဲ့ App တွေ ရေးတဲ့အခါ အဆင့်များတဲ့ အလုပ်တွေကို စာကြောင်း တစ်ကြောင်းတည်းနဲ့ ပြီးအောင် ရေးချင်ရင် ဒီ .. ကို မကြာခဏ သုံးလေ့ရှိပါတယ်။

  // ဥပမာ - ဝန်ထမ်း အချက်အလက် (Object) တည်ဆောက်ခြင်း:
  // .. မပါရင် တစ်ကြောင်းချင်းစီ လိုက်ရေးနေရပါတယ်။

  // Dart
  Employee emp = Employee.empty();
  emp.name = "Aung Aung";
  emp.age = 25;
  emp.role = "Developer";
print("Emp 2 is : ${emp.age}");
  // .. ပါရင် တစ်ဆက်တည်း တန်းရေးလို့ ရသွားပါတယ်။ (ကုဒ် ပိုတို၊ ပိုရှင်းသွားပါတယ်)

  // Dart
  Employee emp2 = Employee.empty()
    ..name = "Aung Aung"
    ..age = 25
    ..role = "Developer";
  // အနှစ်ချုပ်: .. (Cascade) ဆိုတာ Object တစ်ခုတည်းအပေါ်မှာ အလုပ်တွေ အများကြီးကို တောက်လျှောက် ဆက်တိုက် ခိုင်းစေချင်တဲ့အခါ သုံးတဲ့ အလွန်အသုံးဝင်တဲ့ သင်္ကေတ ဖြစ်ပါတယ်။
  print("Emp  is : ${emp2.name}");
}

class Employee {
  late String name;
  late int age;
  late String role;

  // Dart ဟာ Java နဲ့ အလုပ်လုပ်ပုံ တော်တော်များများ ဆင်တူပေမယ့်၊ ဒီ Constructor တည်ဆောက်တဲ့ နေရာမှာတော့ Java လိုမျိုး နာမည်တူ Constructor တွေ အများကြီး ထပ်ခါထပ်ခါ တည်ဆောက်ခွင့် (Constructor Overloading) ကို ခွင့်မပြုထားပါဘူး။

  // သင်ရေးထားတဲ့ ကုဒ်မှာ Error တက်ရတဲ့ အကြောင်းရင်း (၂) ခု ရှိပါတယ်-
  // ၁။ Employee() နှင့် Employee(this.name, ...) ဟု နာမည်တူ (၂) ခု ဆောက်ထားခြင်း။
  // ၂။ Null Safety စည်းကမ်းအရ String name; ဟု ကြေညာထားလျှင် အလွတ်ထားခွင့် မရှိခြင်း (တန်ဖိုး ချက်ချင်းထည့်ပေးရမည် သို့မဟုတ် late ခံရပါမည်)။

  // ဒါပေမယ့် စိတ်ပူစရာ မလိုပါဘူး။ Dart မှာ Java လိုမျိုး ပုံစံမျိုးစုံနဲ့ Object တည်ဆောက်ချင်ရင် အောက်ပါ အကောင်းဆုံး နည်းလမ်း (၂) ခုထဲက တစ်ခုကို သုံးနိုင်ပါတယ်။

  Employee.empty();

  Employee(this.name, this.age, this.role);
}
