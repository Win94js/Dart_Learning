// Class တစ်ခုမှာ အဓိက လုပ်ဆောင်စရာ အလုပ် (၁) ခုတည်းသာ ရှိတဲ့အခါ Code ကို ပိုမို ရှင်းလင်းသွားစေဖို့ သုံးပါတယ်။
class CheckValidPassword {
  // No callable
  bool validate(String password) {
    return password.length >= 8;
  }
}

class CheckValidPass {
  int a = 0;
  int b = 0;

  int add(int? a, int? b) {
    this.a = a ?? 0;
    this.b = b ?? 0;
    return this.a + this.b;
  }

  void call(String pas, [int? a, int? b]) {
    if (pas.length >= 8) {
      print("Password length is : ${pas.length >= 8}");
      print("a+b result is : ${add(a, b)}");
    } else {
      print("Please enter valid password.");
    }
  }
}

void main() {
  var check = CheckValidPassword();
  print(
    "Password length validate without callable method: ${check.validate("alpha")}",
  );

  var check2 = CheckValidPass();
  check2("Alpha Aquarium Zone", 5, 9);
  check2("Alpha", 5, 5);
}
