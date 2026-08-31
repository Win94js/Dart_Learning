import 'dart:async';

Future<String> fetchTankPrice() {
  return Future.delayed(Duration(seconds: 10), () {
    return "Planted Tank : 50,000 MMk";
  });
}

void main() async {
  // ၁။ ဤ Timer သည် နောက်ကွယ်မှ အခြားလုပ်စရာတစ်ခု (ဥပမာ - UI Animation သို့မဟုတ် User Scroll ဆွဲခြင်း) ဟု သဘောထားပါ။
  // ၂ စက္ကန့် တစ်ခါ အလုပ်လုပ်နေပါမည်။
  bool isLoading = true;
  Timer myTimer = Timer.periodic(Duration(seconds: 2), (timer) {
    print("   ---> Working behind the thread,(Not freeze app)");
  });

  try {
    String tankPrice = await fetchTankPrice();
    print("Tank price is $tankPrice");
  } catch (e) {
    print("Error occur during the fetch tank price : ${e.toString()}");
  } finally {
    isLoading = false;
    myTimer.cancel();
  }

  print("1. Main function starting waiting 10 sec...");

  // ၂။ ဤနေရာတွင် main() Function က ၁၀ စက္ကန့် ရပ်စောင့်နေပါမည်။
  // သို့သော် အလုပ်သမား (Thread) သည် မအားပါဘူး၊ အပေါ်က Timer ကို သွားသွား အလုပ်လုပ်ပေးနေပါမည်။
  await Future.delayed(Duration(seconds: 4));

  print("2. Something execute.... (10 Time up)");
}
