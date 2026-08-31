// Generator mean = Dart မှာ Data တွေကို တစ်ခါတည်း အလုံးအရင်းနဲ့ မဟုတ်ဘဲ တစ်ခုချင်းစီ အစီအစဉ်တကျ ထုတ်ပေးတဲ့ Generators (ထုတ်လုပ်ပေးသည့် စက်ရုံ) တွေအကြောင်းကို ရှင်းပြထားတာပါ။
// သာမန် Function တစ်ခုက အဖြေ (Return) ပြန်ပေးရင် Data တွေအားလုံးကို ပုံးတစ်ပုံးထဲ ထည့်ပြီး (ဥပမာ - List ကြီးတစ်ခုလုံး) တစ်ခါတည်း ပြန်ပေးပါတယ်။ ဒါပေမယ့် Generator တွေကတော့ ရေပိုက်ခေါင်းကနေ ရေတစ်စက်ချင်း ကျလာသလို Data ကို တစ်ခုချင်းစီ (Sequence of values) လိုအပ်သလို ထုတ်ပေး (Yield) တာ ဖြစ်ပါတယ်။ (JavaScript မှာ သုံးခဲ့တဲ့ function* နဲ့ yield အလုပ်လုပ်ပုံနဲ့ လုံးဝ အတူတူပါပဲ)။

// ၁။ Synchronous Generator (အချိန်ဆွဲရန်မလိုဘဲ ချက်ချင်းထုတ်ပေးခြင်း)
// ပြန်ပေးမည့်အရာ (Returns): Iterable (List လိုမျိုး တစ်ခုချင်းစီ ဆွဲထုတ်လို့ရတဲ့ Data အစုအဝေး)။

// အလုပ်လုပ်ပုံ: Data တွေကို အင်တာနက်ကနေ ဆွဲစရာမလို၊ အချိန်စောင့်စရာမလိုဘဲ ချက်ချင်း တစ်ခုချင်း ထုတ်ပေးချင်တဲ့အခါ သုံးပါတယ်။

// ရေးသားနည်း: Function နာမည်နောက်မှာ sync* လို့ တပ်ပေးရပြီး၊ Data ထုတ်ပေးဖို့ return အစား yield ကို သုံးရပါတယ်။

Iterable<int> countToThree() sync* {
  //Data တွေကို အချိန်စောင့်စရာမလိုဘဲ တစ်ခုချင်း ထုတ်ချင်ရင် sync* (Iterable) ကို သုံးပြီး
  yield 1;
  yield 2;
  yield 3;
}

Iterable<String> processPayroll(List<String> employeeIds) sync* {
  //၁။ sync* ဖြင့် အကြီးစား Data များ ကိုင်တွယ်ခြင်း (Iterable)
  // ဝန်ထမ်းထောင်နဲ့ချီတဲ့ လစာမှတ်တမ်းတွေကို Memory ပေါ် တစ်ခါတည်း အကုန်ဆွဲတင်မယ့်အစား၊ လိုအပ်မှ တစ်ယောက်ချင်းစီ ဆွဲထုတ်တဲ့ နေရာမှာ sync* ကို သုံးပါတယ်။
  for (var id in employeeIds) {
    yield "Payroll processed for : $id";
  }
}

// ၂။ Asynchronous Generator (အချိန်စောင့်၍ တစ်ခုချင်းစီ ထုတ်ပေးခြင်း)
// ပြန်ပေးမည့်အရာ (Returns): Stream (အချိန်နဲ့အမျှ ဆက်တိုက် ဝင်လာမယ့် Data ရေစီးကြောင်း)။
// အလုပ်လုပ်ပုံ: Data တစ်ခုနဲ့ တစ်ခုကြားမှာ အချိန်စောင့်ရတာမျိုး (ဥပမာ - စက္ကန့်တိုင်းမှာ အချိန်ကို ပြသပေးတာမျိုး၊ ဒေါင်းလုဒ်ဆွဲနေတဲ့ ရာခိုင်နှုန်းကို တစ်စတစ်စချင်း ပြပေးတာမျိုး၊ Real-time Chat ကနေ စာတွေ ဝင်လာတာမျိုး) တွေမှာ သုံးပါတယ်။
// ရေးသားနည်း: Function နာမည်နောက်မှာ async* လို့ တပ်ပေးရပြီး၊ သူလည်း return အစား yield ကိုပဲ သုံးပါတယ်။

Stream<int> countToThreeAsync() async* {
  //အချိန်ကာလတစ်ခုအလိုက် တဖြည်းဖြည်းချင်းစီ Data တွေ ဝင်လာတာကို ဖမ်းယူချင်ရင်တော့ async* (Stream)
  yield 1;
  await Future.delayed(Duration(seconds: 1));
  yield 2;
  await Future.delayed(Duration(seconds: 1));
  yield 3;
}

Stream<String> runMigrationProcess() async* {
  //၂။ async* ဖြင့် အချိန်နှင့်အမျှ Data များ စီးဆင်းစေခြင်း (Stream)
  // Database Migration လိုမျိုး အဆင့်လိုက် လုပ်ရတဲ့ လုပ်ငန်းစဉ်တွေမှာ၊ နောက်ကွယ်က အလုပ်လုပ်နေချိန်အတွင်း UI ဘက်ကို Progress Status တွေ ဆက်တိုက် ပြန်လှမ်းပို့ပေးဖို့ async* ကို သုံးပါတယ်။
  List<String> tables = ["Users", "Attendance", "Payroll"];
  for (var table in tables) {
    await Future.delayed(Duration(seconds: 1));
    yield "Migrated $table table successfully";
  }
}

Stream<int> countToFive() async* {
  //၃။ yield* (ကြယ်ပွင့်) ၏ စွမ်းအား
  // Generator တစ်ခုထဲကနေ နောက်ထပ် Generator တစ်ခု (သို့) ရှိပြီးသား List/Stream ကြီးတစ်ခုလုံးကို တစ်လုံးချင်းစီ ထပ်ခွဲမထုတ်နေဘဲ အုပ်စုလိုက် တစ်ခါတည်း လွှဲပေးချင်ရင် yield* ကို သုံးပါတယ်။
  yield 1;
  yield 2;
  yield* Stream.fromIterable([3, 4, 5]);
}
