// Static Variable (Class Variable)
class Student {
  String
  name; // Instance Variable (ကျောင်းသားတစ်ယောက်ချင်းစီအတွက် သီးခြားဖြစ်သည်)
  static int studentCount =
      0; // Static Variable (ကျောင်းသားအားလုံးအတွက် ဘုံဖြစ်သည်)

  Student(this.name) {
    studentCount++;
  }
}

// Static Method (Class Method / Utility Functions)
// Object ဆောက်စရာ မလိုဘဲ သီးခြား တွက်ချက်မှုများ သို့မဟုတ် Helper/Utility Function များကို စုစည်းထားရန် သုံးသည်။

class MathUtils {
  static const double pi = 3.14159;

  static double calculateArea(double radius) {
    return pi * radius * radius;
  }
}

// Static Method:

// Class တစ်ခုခု၏ အတွင်းတွင် တည်ရှိရသည်။

// ခေါ်သုံးသည့်အခါ Class နာမည်ကို မဖြစ်မနေ ခံခေါ်ရသည် (ClassName.methodName())။

// Top-Level Function:

// မည်သည့် Class ၏ အပြင်ဘက်၊ File ရဲ့ ထိပ်ဆုံး (သို့မဟုတ် သီးသန့်နေရာ) တွင် တည်ရှိသည်။

// ခေါ်သုံးသည့်အခါ Class နာမည် လုံးဝ မလိုဘဲ Function နာမည်ကို တိုက်ရိုက်ခေါ်ရသည် (methodName())။

// ===========================================================

// ၃။ သတိပြုရမည့် အရေးကြီး စည်းမျဉ်းများ

// Static Method ထဲတွင် this သုံး၍ မရပါ:

// Static Method သည် မည်သည့် Instance ကိုမှ ကိုယ်စားမပြုသောကြောင့် this keyword ကို လုံးဝ အသုံးမပြုနိုင်ပါ။

// Static Method သည် Instance Variable များကို တိုက်ရိုက် ခေါ်၍ မရပါ:

// Static Method အတွင်းမှနေ၍ Class ၏ သာမန် (Non-static) Variable နှင့် Method များကို တိုက်ရိုက် လှမ်းခေါ်ခွင့် မရှိပါ။

// Instance မှတစ်ဆင့် Static Variable ကို ခေါ်၍ မရပါ (Java နှင့် ကွာခြားချက်):

// Java တွင် s1.studentCount ဟု ခေါ်ခွင့်ရှိသော်လည်း Dart တွင် Compile Error တက်ပါမည်။ Student.studentCount ဟု Class နာမည်ဖြင့်သာ မဖြစ်မနေ ခေါ်ရပါမည်။

class StringUtils {
  static bool isEmpty(String? s) => s == null || s.isEmpty;
}

bool isEmpty2(String? s) => s == null || s.isEmpty;

//   Dart 2 (နည်းဟောင်း - Private Constructor သုံးရသည်):
class DatabaseHelper {
  // အပြင်လူ Object မဆောက်နိုင်စေရန် Private Constructor အပိုတစ်ခု မဖြစ်မနေ ထည့်ရေးခဲ့ရသည်-
  DatabaseHelper._internal();

  static final DatabaseHelper instance = DatabaseHelper._internal();
}

// Dart 3 (နည်းသစ် - abstract final သုံးခြင်း):
abstract final class AppConstants {
  // Constructor တွေ အပိုရေးစရာ မလိုတော့ဘဲ Modifier (၂) ခုတည်းဖြင့် "ဤ Class သည် Static member များကို သိုလှောင်ရန်အတွက်သာ ဖြစ်သည်" ဟု Compiler အား တိုက်ရိုက် အမိန့်ပေးလိုက်ခြင်း ဖြစ်သည်။
  static const String appName = "Alpha Aquarium Zone";
  static const int timeOutSeconds = 30;
}

// ===================================================================
// Static Member များကို Subclass က @override လုပ်၍ မရခြင်း (No Polymorphism)
// class Animal {
//   static void run() => print("Animal is running");
// }

// class Dog extends Animal {
//   // ❌ @override static void run() => ... (ရေး၍မရပါ)
// }

// ===================================================================
// Static Getter နှင့် Setter များ သုံးနိုင်ခြင်း

// class AppConfig {
//   static String get appTitle => "Alpha Aquarium v1.0";
// }

// ခေါ်ယူပုံ: AppConfig.appTitle (ကွင်းစ/ကွင်းပိတ် မလိုပါ)
// ===================================================================
// Modern Dart တွင် Static Utils များအစား Extension Methods ကို ပိုသုံးလာခြင်း
// StringUtils.isEmpty(text) ကဲ့သို့ Static class ဆောက်မည့်အစား Modern Dart တွင် Extension Method ဖြင့် တိုက်ရိုက် ချဲ့ထွင်ရေးသားလေ့ရှိသည်။
extension StringExtension on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;
}

extension StringUtilExtension on String {
  String get capatalize {
    if (isEmpty) return this;
    return "${this[0].toUpperCase()}${substring(1)}";
  }

  bool get isValidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }
}

// ===================================================================
// Nullable Type (String?) အတွက် Null-Safety Extension
extension NullableStringExtension on String? {
  bool get isNullOrEmpty2 {
    return this == null || this!.trim().isEmpty;
  }
}

// ===================================================================
// int / num အတွက် ချဲ့ထွင်ခြင်း (Time Duration & Currency)
extension IntExtension on int {
  Duration get second => Duration(seconds: this);
  Duration get days => Duration(days: this);

  String get toKyats => "$this MMK";
}

// ===================================================================

// Lazy Initialization (Static Variables များ အလိုအလျောက် Lazy ဖြစ်ခြင်း)
class HeavyService {
  static final String apiClient = _initClient2();

  static String _initClient2() {
    print("API client Initialized.");
    return "Client Instance";
  }
}
// ===================================================================

// Static Members များကို Subclass ထံမှ ခေါ်ယူ၍ မရခြင်း
// Java တွင် မိဘ Class ၏ static method ကို သားသမီး Class နာမည်ဖြင့် လှမ်းခေါ်ခွင့်ရှိသော်လည်း Dart တွင် လုံးဝ ခေါ်၍မရပါ။ သတ်မှတ်ထားသော Class နာမည်ဖြင့်သာ တိုက်ရိုက် ခေါ်ရသည်။
class Parent {
  static final String name = "Parent";
  static void greet() => print("Hello this is from parent");
}

class Child extends Parent {}

void test() {
  Parent.name;
  // Child.name;// ❌ Compile Error တက်မည် (Java တွင် ရသော်လည်း Dart တွင် မရပါ)
  Parent.greet();
  // Child.greet();// ❌ Compile Error တက်မည် (Java တွင် ရသော်လည်း Dart တွင် မရပါ)
}

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();
}

void main() async {
  StringUtils.isEmpty("test");
  isEmpty2("empty 2");

  var s1 = Student("aung aung");
  var s2 = Student("Aye Aye");
  //  var student = new Student(name);  // Object မလိုဘဲ Class နာမည်ဖြင့် တိုက်ရိုက် ခေါ်ယူသည်
  print("Total students are ${Student.studentCount}");

  double area = MathUtils.calculateArea(5);

  print("Area calculated result is : $area");

  // ၁။ Instance မှတစ်ဆင့် Static Member ခေါ်ယူခြင်း
  // var s4 = Student();
  // print(s4.studentCount);// ❌ Dart တွင် Compile Error တက်မည်
  print(Student.studentCount);

  // ==================================================================================
  //Dart 2
  var db1 = DatabaseHelper.instance;
  var db2 = DatabaseHelper.instance;
  print(identical(db1, db2)); // memory  address တူမတူ စစ်တာ

  //factory constructor
  var api1 = ApiService();
  var api2 = ApiService();

  print("factory constructor : ${identical(api1, api2)}");
  ///////////////////
  ///
  ///Dart 3
  print(AppConstants.appName);

  // ❌ ၂။ abstract ကြောင့် Object ဆောက်၍ မရပါ (Compile Error)
  // var obj = AppConstants();

  // ❌ ၃။ final ကြောင့် extends / implements လုပ်၍ မရပါ (Compile Error)
  // class ExtraConstants extends AppConstants {}

  // ==================================================================================

  var name = "aung aung";
  var email = "aung@gmail.com";
  String? name2 = " ";
  if (name2.isNullOrEmpty2) {
    print("Please enter a valid name");
  }
  print(name.capatalize);
  print(email.isValidEmail);

  // await Future.delayed(2.second);
  // print("2 seconds passed");
  print(5000.toKyats);
  HeavyService.apiClient;
}
