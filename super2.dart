class SuperAlpha {
  String fname = "Neon Tetra";
  static String fname2 = "Tiger Barb";

  String get  name => fname2;

  void printInfo() {
    print("Welcome to Alpha Aquarium zone \n Your inside the parent Class ");
  }
}

class SubAlpha extends SuperAlpha {
  void info() {
    print("Your calling from sub alpha.");

    // &&&&&&&&&&&&&&&
    print(super.fname);
//     super.fname (Current Instance's Inherited Variable)

// SubAlpha alpha = SubAlpha(); ဖြင့် ဆောက်ထားပြီးသား လက်ရှိ Object ၏ Memory ပေါ်တွင် တည်ရှိနေသော fname တန်ဖိုးကို လှမ်းဖတ်ခြင်း ဖြစ်သည်။

// အကယ်၍ SubAlpha ထဲတွင် fname ကို တန်ဖိုးပြင်ဆင်ထားပါက မူလ Parent တန်ဖိုးကို လှမ်းယူလိုသည့်အခါ သုံးသည်။

    // &&&&&&&&&&&&&&&
    print(SuperAlpha().fname); 
//     SuperAlpha().fname (Brand New Object Instantiation)
// ဤလိုင်း အလုပ်လုပ်သည့် အချိန်တွင် SuperAlpha Object အသစ်စက်စက် တစ်ခုကို Memory ပေါ်တွင် သီးခြား ထပ်ဆောက်လိုက်သည်။
// ထို့နောက် အသစ်ဆောက်လိုက်သော Object ထဲမှ fname ကို ယူပြီးသည်နှင့် ထို Object သည် သုံးစရာ မလိုတော့သဖြင့် Garbage Collector က ပြန်ဖျက်ပစ်ရသည်။ Data တစ်ခုတည်း ဖတ်ရန်အတွက် Object အသစ် ဆောက်ခြင်းသည် Memory နှင့် Performance ကို ဖြုန်းတီးရာ ရောက်သည်။

    // &&&&&&&&&&&&&&&
    print(SuperAlpha.fname2);
    super.printInfo();
  }
}

void main() {
  SubAlpha alpha = SubAlpha();
  alpha.info();
}
