void main() {
  var tan = Aquarium(20, 20);

  QueryBuilder().select("id, name\n").from("products\n").execute();

  var emp1 = Employee(100, 500000, 40000);
  var processor = PayrollProcessor();

  emp1.processMonthlyPay(processor);

  var cart1 = Cart();
  var addItem = cart1.addItem("SOBO Submersible pump", 10000, 10);
  var cartItem1 = CartItem(cart1, "SOBO Air Pump", 3500, 10);
  // cartItem1.updateQuantity(10);
  print("cartItem 1 has : ${cartItem1.productName}");
  print("Cart item 1 is :$cartItem1");
  print("Cart has : $addItem");
    print("Cart item 2 is :$cartItem1");


}

class Tank {
  String name;

  Tank(this.name);

  void updateName(String name) {
    this.name = name;
  }
}

// ၂။ Constructor အချင်းချင်း လွှဲပြောင်းခေါ်ယူခြင်း (Redirecting Constructor)

// Class တစ်ခုတည်းရှိ အခြား Constructor တစ်ခုထံသို့ Parameter များ လွှဲပြောင်းပေးပို့ရန် သုံးသည်-

class Aquarium {
  double len;
  double wid;
  late Filter filter;

  Aquarium(this.len, this.wid) {
    this.filter = Filter(this);
  }
  Aquarium.cube(double size) : this(size, size);
}

// Method Call များတွင် လက်ရှိ Object ကို Argument အဖြစ် ပေးပို့ခြင်း

// ပြင်ပ Service သို့မဟုတ် Helper Method တစ်ခုခုဆီသို့ လက်ရှိ Object တစ်ခုလုံးကို ထည့်ပေးလိုက်ချင်သည့်အခါ သုံးသည်-

class InvoiceService {
  void printInvoice(Order order) {
    print("Order ID : ${order.orderId}, Total : ${order.total}");
  }
}

class Order {
  int orderId;
  double total;

  Order(this.orderId, this.total);

  void generate() {
    var service = InvoiceService();
    service.printInvoice(this);
  }
}

// ၄။ အခြား Constructor ဆီသို့ လက်ရှိ Object ကို Argument အဖြစ် ပေးပို့ခြင်း

// Parent-Child Relationship သို့မဟုတ် Controller ချိတ်ဆက်မှုများတွင် လက်ရှိ Object ကို အခြား Class ၏ Constructor ထံ လွှဲပေးသည့်အခါ သုံးသည်-

class Filter {
  Aquarium tank;
  Filter(this.tank);
}

class QueryBuilder {
  String _query = "";

  QueryBuilder select(String fields) {
    _query += "Select $fields";
    return this;
  }

  QueryBuilder from(String table) {
    _query += "From $table";
    return this;
  }

  void execute() => print("Executing : $_query");
}

class PayrollProcessor {
  double calculateNetSalary(Employee emp) {
    double gross = emp.monthlyIncome + emp.allowance;
    double tax = gross * 0.05;

    return gross - tax;
  }
}

class Employee {
  double monthlyIncome;
  double allowance;
  int id;

  Employee(this.id, this.monthlyIncome, this.allowance);

  void processMonthlyPay(PayrollProcessor payroll) {
    double netPay = payroll.calculateNetSalary(this);
    print(
      'Employee Id : $id has been payment successfully , Total Net Income : $netPay',
    );
  }
}

class CartItem {
  final Cart parentCart;
  final String productName;
  final double unitPrice;
  int quantity;

  CartItem(this.parentCart, this.productName, this.unitPrice, this.quantity);

  void updateQuantity(int newQuantity) {
    quantity = newQuantity;
    parentCart.onQuantityChanged();
  }

  @override
  String toString() {
    // TODO: implement toString
    return "$productName, $unitPrice, $quantity";
  }
}

class Cart {
  final List<CartItem> _items = [];
  double discountPrice = 0.01;

  CartItem addItem(String productName, double unitPrice, int quantity) {
    var item = CartItem(this, productName, unitPrice, quantity);
    _items.add(item);
    return item;
  }

  List<CartItem> get items => items;

  void onQuantityChanged() {
    print("Recalculating the total product quantity in current cart....");
    print("Total Product: ${_items}");
  }
}
