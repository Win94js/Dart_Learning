void main() {
  List<String> alpha1 = ["Tank1", "Tank2", "Tank3"];
  List<String> alpha2 = ["Tank4", "Tank5", "Tank6"];

  alpha1.addAll(alpha2); //addAll() ဖြင့် ရှိပြီးသားကို ပြင်ခြင်း: List အသစ်မဖန်တီးဘဲ၊ မူလ List အဟောင်းထဲကို နောက် List တစ်ခုက Data တွေ အတင်းသွားထည့် (Mutate) တာပါ။

  List<String> alpha3 = []
    ..addAll(alpha1)
    ..addAll(alpha2);
  print(alpha1);
  print(alpha3);

  List<String> alpha4 = ['Tank7', "Tank8", "Tank9"];
  List<String> alpha5 = alpha2 + alpha4;
  print(alpha5);
  List<String> alpha6 = ['Tank10', "Tank11", "Tank12"];

  List<String> alpha7 = [...alpha5, ...alpha6];
  print(alpha7);

  List<String> alpha8 = ['Tank13', "Tank14", "Tank15"];
  List<String> alpha9 = [alpha7, alpha8].expand((element) => element).toList(); //expand() ကို သုံးခြင်း: List တွေ အများကြီးပါတဲ့ List ကြီးတစ်ခု (Nested List) ကို အပြားလိုက် တစ်ကြောင်းတည်းဖြစ်အောင် ဖြန့်ချ (Flatten) တဲ့အခါ သုံးပါတယ်။
  print("Alpha  9 : $alpha9");

  List<String> product1 = ["product1", "product2", "product3", "product4"];
  List<String> product2 = ["product5", "product6", "product7", "product8"];
  List<String> adminUser = ["Admin"];
  bool isAdmin = false;

  List<String> adminProduct = [...product1, if (isAdmin) ...adminUser]; //Collection if နှင့် Spread (...) တွဲသုံးခြင်း: အခြေအနေ (Condition) တစ်ခု မှန်မှသာ နောက် List တစ်ခုကို ပေါင်းထည့်ချင်တဲ့အခါ သုံးပါတယ်။ (ဥပမာ - App မှာ Admin ဖြစ်မှသာ Admin သီးသန့် Menu List တွေကို ပေါင်းပြချင်တဲ့အခါ)။
  print("adminProduct : $adminProduct");

  Iterable<String> product3 = product1.followedBy(product2).toList(); // followedBy() (Lazy Concatenation): ဒါက စောစောက သင်လေ့လာခဲ့တဲ့ Generator တွေနဲ့ သဘောတရား ဆင်ပါတယ်။ List နှစ်ခုကို ချက်ချင်း အတင်းမပေါင်းသေးဘဲ Memory မစားအောင် လိုအပ်မှသာ တစ်ခုပြီးတစ်ခု ဆက်ဖတ်ဖို့ ချိတ်ဆက်ပေးထားတာပါ။ Data အရမ်းများတဲ့အခါ သုံးပါတယ်။
  print("Product3 is : $product3");
}

// ပုံမှန်အခြေအနေ: ဖတ်ရလွယ်ကူတဲ့ Spread Operator (...) နဲ့ + ကို အဓိက သုံးပါ။

// Memory သက်သာချင်လျှင်: Data သောင်းနဲ့ချီ ပါဝင်နေရင် followedBy() ကို သုံးပါ။

// UI ပိုင်းတွင် အခြေအနေအရ ပေါင်း/နှုတ်ချင်လျှင်: Collection if နဲ့ ... ကို တွဲသုံးပါ။
