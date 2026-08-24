
abstract class Payment {
  double amount; // ‌amountကို object ဆောက်စဉ်ကထဲက သိမ်းထား
  Payment(this.amount);
  void pay();
  // void pay(double amount); // amount  ကို payment ပေးတော့မှ parent စီပေး
}

class KBZPay extends Payment {
  KBZPay(super.amount);
  @override
  void pay() => print("Paid $amount by using KBZ QR Pay State-based Method");

  @override
  String toString() => "KBZPay Account";
}

abstract class Payment2 {
  void pay(double amount);
}

class KBZPay2 extends Payment2 {
  @override
  void pay(double amount) =>
      print("Paid $amount by using KBZ QR Pay Stateless Method");

  @override
  String toString() => "KBZPay By Stateless method";
}

void processOrder(Payment paymentMethod) {
  print(
    "Payment is doing by ${paymentMethod.runtimeType}",
  ); // Class name ကို ခေါ်ပေး
  print("Payment is doing by $paymentMethod"); // toString ကို ခေါ်ပေး

  paymentMethod.pay();
}

void processOrder2(Payment2 paymentMethod, double amount) {
  print("Payment is doing by $paymentMethod by using Stateless method");
  paymentMethod.pay(amount);
}

class WavePay extends Payment {
  WavePay(super.amount);

  @override
  void pay() => print("Paid $amount by using WavePay with state-based method.");
  
}

void main() {
  var p = KBZPay(5000); // state-based
  // p.pay();
  processOrder(p);

  var p2 = KBZPay2();
  p2.pay(6000);
  processOrder2(p2, 7000);
}
