// void performCheckIn() {
//  // ၁။ အချိန်စောင့်ရမည်ဖြစ်၍ Future နှင့် async ကို သုံးထားပါသည်
// Future<void> performCheckIn() async {
//   try {
//     print("API သို့ Check-in Data လှမ်းပို့နေပါသည်...");
    
//     // တကယ့် API ခေါ်သည့်ပုံစံ (await ဖြင့် အဖြေကို စောင့်မည်)
//     // await http.post(...);
    
//     // စမ်းသပ်ရန်အတွက် ၂ စက္ကန့် စောင့်ခိုင်းထားခြင်းဖြစ်သည်
//     await Future.delayed(Duration(seconds: 2)); 
    
//     // တမင် Error ထုတ်ပြခြင်း
//     throw FormatException("Server မှ Data ပုံစံလွဲမှားနေပါသည်"); 
    
//   } on SocketException {
//     // UI ဘက်သို့ ပြသရန် (သို့) ထိန်းချုပ်ရန်
//     return Future.error("အင်တာနက်ချိတ်ဆက်မှု မရှိပါ။ Data (Wifi) ပြန်ဖွင့်ပါ။");
    
//   } on TimeoutException {
//     return Future.error("ဆာဗာမှ တုံ့ပြန်မှု နှေးကွေးနေပါသည်။ ပြန်လည်ကြိုးစားပါ။");
    
//   } catch (e, stackTrace) {
//     // ၂။ stackTrace ကိုပါ တွဲဖမ်းထားပါသည်
//     print("မမျှော်လင့်ထားသော အမှားဖြစ်ပွားပါသည်: $e");
    
//     // တကယ့် Real-world တွင် ဤနေရာမှ Crashlytics သို့ လှမ်းပို့ပါသည်
//     // FirebaseCrashlytics.instance.recordError(e, stackTrace);
    
//     return Future.error("စနစ်ချို့ယွင်းမှု ဖြစ်ပွားနေပါသည်။ နောက်မှ ပြန်စမ်းပါ။");
    
//   } finally {
//     print("Loading Spinner ကို ပိတ်လိုက်ပါမည်။"); 
//   }
// }
// }