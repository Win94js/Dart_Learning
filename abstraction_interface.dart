abstract class DatabaseService {
  void connect(); // void connect(){} ဆိုပြီး {} body မပါလို့ implement လုပ်တဲ့ ကောင်က override လုပ်ဖို့လို / Abstract Method
  void disconnect();

  void display() {
    print("Displaying the data....");
  }
  //   implements ကို သုံးလိုက်သည်နှင့် Dart သည် Parent class ထဲရှိ ရေးထားပြီးသား Code/Logic (Body {}) များကို လုံးဝ လျစ်လျူရှု (လွှင့်ပစ်) လိုက်ပြီး Method အမည်စာရင်း (Contract/Interface) အဖြစ်သာ သတ်မှတ်လိုက်သောကြောင့် ဖြစ်ပါသည်။

  // အဓိက သဘောတရား ကွာခြားချက်

  // extends (အမွေဆက်ခံခြင်း): Parent ဆီက ရေးပြီးသား Code တွေကို အဆင်သင့် အမွေယူသုံးသည်။ မိမိ ပြင်ချင်သည့် Method တစ်ခုတည်းကိုသာ ရွေးပြီး @override လုပ်နိုင်သည်။

  // implements (စာချုပ်ချုပ်ဆိုခြင်း): Parent ဆီက Code တွေကို ဘာတစ်ခုမှ အမွေမယူပါ။ "Parent မှာ ရှိသော Method အားလုံး ငါ့ဆီမှာလည်း ရှိပါစေမည်၊ သို့သော် Logic အားလုံးကို ငါ့ကိုယ်ပိုင် ပုံစံဖြင့် အစအဆုံး ကိုယ်တိုင် အကုန်ပြန်ရေးပါမည်" ဟု ကတိပေးလိုက်ခြင်း ဖြစ်သည်။
}

// implements သုံးပါက method အားလုံးကို မဖြစ်မနေ ကိုယ်တိုင် ပြန်ရေးပေးရသည်

class MySqlService implements DatabaseService {
  @override
  void connect() => print("Connected to MySql Database");

  @override
  void disconnect() => print("Disconnected from MySql Database");

  @override
  void display() => print("Displaying MySql database data");

  @override
  String toString() {
    // TODO: implement toString
    return "MySQL Database";
  }
}

class PostgreSQL implements DatabaseService {
  @override
  void connect() => print("Connected to PostgreSQL Database.");

  @override
  void disconnect() => print("Disconnected from PostgreSQL Database ");

  @override
  void display() => print("Displayig the Postgresql Database data");

  @override
  String toString() {
    // TODO: implement toString
    return "PostGreSQL Database";
  }
}

class MockDataBase extends DatabaseService {
  @override
  void connect() {
    print("Mock database connectting.....");
  }

  @override
  void disconnect() {
    print("Mock database disconnected..");
  }

  @override
  String toString() {
    // TODO: implement toString
    return "MockDatabase data";
  }
}

class AppManager {
  final DatabaseService db;
  AppManager(this.db);

  void startApp() {
    db.connect();
    print("Application Start Running.....");
  }

  void stopApp() {
    db.disconnect();
    print("Application Stop...");
  }

  void displayData() {
    db.display();
    print("Displayign $db data");
  }
}

void main() {
  // Dependency Injection (Business Logic နှင့် Database ကို ချိတ်ဆက်ခြင်း)
  var app1 = AppManager(MySqlService());
  app1.startApp();

  var app2 = AppManager(PostgreSQL());
  app2.startApp();

  var app3 = AppManager(MockDataBase());
  app3.displayData();
}
