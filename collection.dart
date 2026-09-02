import "dart:collection";

// ၁။ final (လုံးဝ အပိတ် - The Lockdown)
// သဘောတရား: "ငါရေးထားတဲ့အတိုင်းပဲ အတိအကျ သုံးပါ။ ဒီဖိုင် (Library) ရဲ့ အပြင်ဘက်ကနေ ဘယ်သူမှ လာပြီး အမွေဆက်ခံတာ (extends) တွေ၊ ပုံတူကူးချတာ (implements) တွေ လုံးဝ (လုံးဝ) လုပ်ခွင့် မရှိဘူး။"

// ဘယ်အချိန်မှာ သုံးသင့်လဲ?
// ကိုယ်ရေးထားတဲ့ Data Class တွေ၊ လုံခြုံရေး လော့ဂျစ်တွေကို တခြား Developer တွေက သူတို့စိတ်ကြိုက် လိုက်ပြင်တာ၊ Class အသစ်ပွားပြီး Overrides တွေ လျှောက်လုပ်တာကို တားဆီးချင်တဲ့အခါ သုံးပါတယ်။

// ဥပမာ: final class EmployeeData { ... }

// အကျိုးကျေးဇူး: ဒီ EmployeeData ကို တခြားဖိုင်ကနေ class MyData extends EmployeeData ဆိုပြီး လုပ်လို့မရတော့တဲ့အတွက် အချက်အလက်တွေ လုံခြုံသွားပါတယ်။

// ၂။ base (အခြေခံကို မဖျက်ရ - The Core Logic Protector)
// သဘောတရား: "extends နဲ့ အမွေယူပြီး လိုချင်တာ ထပ်ပေါင်းထည့်လို့ ရတယ်။ ဒါပေမယ့် implements နဲ့ အခွံချည်းပဲ ယူပြီး အတွင်းက လော့ဂျစ်တွေကို မင်းဘာသာ အသစ်ပြန်ရေးခွင့် မရှိဘူး။"

// ဘယ်အချိန်မှာ သုံးသင့်လဲ?
// သင့်ရဲ့ Class ထဲမှာ နောက်ကွယ်ကနေ တွက်ချက်ထားတဲ့ မပါမဖြစ် အရေးကြီးတဲ့ အလုပ်လုပ်ပုံတွေ (State / Logic) ပါနေတဲ့အခါမျိုးမှာ သုံးပါတယ်။
// စောစောက LinkedListEntry ဆိုရင် နောက်ကွယ်မှာ မှတ်ဉာဏ် (Memory) ကို ရှေ့ဆက်/နောက်ဆုတ် လုပ်မယ့် လော့ဂျစ်တွေ ပါပြီးသားပါ။ တကယ်လို့ တခြားသူက implements လုပ်လိုက်ရင် အဲ့ဒီ လော့ဂျစ်တွေ ပါမလာတော့ဘဲ Error တက်သွားမှာမို့လို့ base လို့ တပ်ပြီး "ငါ့လော့ဂျစ်တွေကို မဖြစ်မနေ အမွေယူရမယ် (extends ပဲ လုပ်ရမယ်)" လို့ ကန့်သတ်လိုက်တာပါ။

// ၃။ sealed (အမျိုးအစား ကန့်သတ်ချက် - The Exhaustive Switch)
// သဘောတရား: "ငါ့ရဲ့ မိသားစုဝင် (Subclasses) ဘယ်နှခု ရှိတယ်ဆိုတာ ဒီဖိုင်ထဲမှာပဲ အတိအကျ သတ်မှတ်ထားတယ်။ အပြင်ကနေ လာတိုးလို့ မရဘူး။ ပြီးတော့ ငါ့ကို တိုက်ရိုက် Object ဆောက်သုံးခွင့် မရှိဘူး။"

// ဘယ်အချိန်မှာ သုံးသင့်လဲ?
// Flutter မှာ State Management (မျက်နှာပြင် အခြေအနေများ) ကို ခွဲခြားတဲ့ နေရာမှာ အများဆုံး (၁၀၀%) သုံးပါတယ်။ ဥပမာ - API ကနေ Data ဆွဲတဲ့အခါ အခြေအနေ (၃) ခုပဲ ရှိနိုင်ပါတယ် (Loading, Success, Error)။ ဒါကို sealed သုံးပြီး ကန့်သတ်လိုက်ပါတယ်။

// ဖိုင်တစ်ခုထဲတွင်သာ အတိအကျ ကန့်သတ်ထားသည်
sealed class CheckInState {} //တခြားဖိုင်ကနေ လာပွားယူခွင့် ပိတ်လိုက်ခြင်း (File Restriction)
// sealed လို့ ရှေ့ကနေ တပ်လိုက်တာနဲ့၊ အဲ့ဒီ CheckInState ကို အမွေဆက်ခံမယ့် (extends/implements) သားသမီး Class တွေ အားလုံးဟာ သူနဲ့ ဖိုင်တစ်ခုတည်း (Same File) ထဲမှာပဲ မဖြစ်မနေ ရှိရပါမယ်။
class LoadingState extends CheckInState {}
class SuccessState extends CheckInState { final String message; SuccessState(this.message); }
class ErrorState extends CheckInState { final String error; ErrorState(this.error); }

void showUI(CheckInState state) {
  // Switch ဖြင့် စစ်ဆေးရာတွင် တစ်ခုခု ကျန်ခဲ့လျှင် (ဥပမာ Error ကို မစစ်မိလျှင်) 
  // IDE က "Error မစစ်ရသေးဘူး" ဆိုပြီး ချက်ချင်း အနီရောင်ပြပေးပါသည်
  switch (state) {
    case LoadingState():
      print("Loading...");
    case SuccessState(message: var msg):
      print("Success: $msg");
    case ErrorState(error: var err):
      print("Error: $err");
  }
}

// ===============================================================
// ၁။ ချိတ်ဆက်မည့် အဖုလေး (Node) တည်ဆောက်ခြင်း
base class ApprovalStep extends LinkedListEntry<ApprovalStep> {
  final String roleName;

  ApprovalStep(this.roleName);

  @override
  String toString() => roleName;

}

base class Box extends LinkedListEntry<Box> {
    final String contents;
    final int number;
    
    Box(this.contents, this.number);
}

void main(){
  // ၂။ ကွင်းဆက်ကြီး တည်ဆောက်ခြင်း
  LinkedList<ApprovalStep> workflow = LinkedList<ApprovalStep>();

  var manager = ApprovalStep("Manager");
  var hr = ApprovalStep("HR");
  workflow.add(manager);
  workflow.add(hr);

// ထူးခြားချက်: Manager နှင့် HR ကြားထဲသို့ Director ကို အလွယ်တကူ ကြားညှပ်ထည့်နိုင်ပါသည်
  var director = ApprovalStep("Director");  
  manager.insertAfter(director); // director အပြီးတွင် manager ထည့်ခြင်း

  for(var step in workflow){
    print(step);
  }

  showUI(LoadingState());
  showUI(SuccessState("Data loaded successfully"));
  showUI(ErrorState("Failed to load data"));


  final myLinkedList = LinkedList<Box>();
    
    // Adding elements to the LinkedList
    myLinkedList.add(Box('First Box', 1));
    myLinkedList.add(Box('Second Box', 2));
    myLinkedList.add(Box('Third Box', 3));
    
    // Iterating over the LinkedList
    for (final box in myLinkedList) {
        print(" ${box.contents} , ${box.number}");
    }
    
    // Remove an element from the LinkedList
    final boxToRemove = myLinkedList.firstWhere(
        (box) => box.contents == 'Second Box',
    );
    boxToRemove.unlink();
    
    print('');
    
    print('After removal:');
    for (final box in myLinkedList) {
        print(" ${box.contents} , ${box.number}");
    }
}