class Employee {
  String name;
  int salary;

  Employee(this.name, this.salary) {
    // ၁။ လစာသည် သုည သို့မဟုတ် အပေါင်းဂဏန်းသာ ဖြစ်ရမည်ဟု စည်းကမ်းသတ်မှတ်ခြင်း
    // အကယ်၍ အနုတ်ဖြစ်နေပါက နောက်က စာသားကို ထုတ်ပြပြီး ကုဒ်ကို ချက်ချင်း ရပ်ပစ်မည်
    assert(salary >= 0, "Error: Employee $name 's salary cannot be negative. Salary: $salary");
  }
}

void main() {
  // မှန်ကန်သော Data (ပြဿနာမရှိဘဲ ဆက်အလုပ်လုပ်မည်)
  Employee emp1 = Employee("Aung Aung", 500000);

  // မှားယွင်းသော Data (Development အချိန်တွင် ချက်ချင်း Error တက်ပြီး ရပ်သွားမည်)
  // ထို့ကြောင့် Database ထဲသို့ အမှားရောက်သွားခြင်းမှ ကြိုတင်ကာကွယ်နိုင်သည်
  Employee emp2 = Employee("Kyaw Kyaw", -10000);
}


// ဘယ်အချိန်မှာ assert ကို သုံးသင့်လဲ?
// Function များ၏ Parameter များကို စစ်ဆေးရန်: ကိုယ်ရေးထားတဲ့ Function ကို တခြား Developer က လာသုံးတဲ့အခါ Data အမှားတွေ မထည့်မိအောင် ကာကွယ်ဖို့။

// API မှ ဝင်လာသော Data များကို စစ်ဆေးရန်: မျှော်လင့်ထားတဲ့ Data ပုံစံ မှန်/မမှန် စစ်ဆေးဖို့။

// အနှစ်ချုပ်: assert ဟာ Developer တွေအတွက် ကိုယ့်ကုဒ်ကို ယုံကြည်မှုရှိရှိ ရေးနိုင်အောင် ကူညီပေးတဲ့ လက်ထောက်တစ်ယောက်လိုပါပဲ။