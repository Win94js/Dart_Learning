void printInt(List<int> x) => print(x);

void main() {
  var list = [];
  list.add(1000);
  list.add(2000);
  // printInt(list); // The argument type 'List<dynamic>' can't be assigned to the parameter type 'List<int>'.

  var list2 = <int>[];
  list2.add(1000);
  list2.add(50000);

  printInt(list2);

  dynamic bool2 = true;
  dynamic int3 = 1234;
  int myNum = 1123;

  var hello = "hello";
  bool2 = hello;
  int3 = hello;
  hello = bool2;
  // hello = myNum;
  // myNum = bool2; // error တက်မယ်
  // print("${bool2.runtimeType}, $int3");

  dynamic value = "Hello";
  bool isTrue = value;

  //   dynamic myData = 100; // အထဲမှာ int (ဂဏန်း) ရှိနေပါသည်
  // String text = "Hello";

  // // dynamic ဖြစ်နေသည့်အတွက် Dart Compiler က Error မပြဘဲ မျက်စိမှိတ် ခွင့်ပြုပေးလိုက်ပါသည်
  // text = myData;
  // အပေါ်က ကုဒ်ကို ရေးနေတုန်းမှာ မျဉ်းနီတားပြီး Error လုံးဝ ပြမည် မဟုတ်ပါ။ ဘာကြောင့်လဲဆိုတော့ myData က dynamic ဖြစ်နေလို့ Dart က "ဒီ Developer ဘာလုပ်နေလဲ သူသိတယ်၊ ငါစစ်ပေးစရာ မလိုဘူး" ဆိုပြီး ယုံကြည်ပြီး လွှတ်ပေးလိုက်လို့ပါ။

  // ဒါပေမယ့် App ကို တကယ် Run လိုက်တဲ့အခါ (Runtime) ကျမှသာ String ထဲကို ဂဏန်း (100) အတင်းသွားထည့်မိသလို ဖြစ်သွားပြီး App ကြီး ချက်ချင်း Crash (ပိတ်ကျ) သွားပါလိမ့်မယ်။

  // အနှစ်ချုပ်:
  // dynamic ဟာ လွတ်လပ်မှုကို ပေးပါတယ်။ ဒါပေမယ့် သူများဆီ Data သွားပေးတဲ့အခါ လက်ခံမယ့်သူရဲ့ Type နဲ့ ကိုက်ညီမှု ရှိ/မရှိဆိုတာကို Dart က ကူညီစစ်ဆေးပေးတော့မှာ မဟုတ်ဘဲ၊ Developer ကိုယ်တိုင် သေချာ တာဝန်ယူရတဲ့ သဘော ဖြစ်သွားပါတယ်။ (ဒါကြောင့် လက်တွေ့ လုပ်ငန်းခွင်တွေမှာ မလိုအပ်ဘဲ dynamic ကို သုံးလေ့ မရှိကြပါဘူး)။
}
