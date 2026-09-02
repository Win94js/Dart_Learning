void main() {
  String name = "Aung Kyaw Win";

  var splitName = name.split('');
  var joinSplitName = splitName.join('-');
  var joinSplitName2 = splitName.join('');
  var joinSplitName3 = splitName.join(' ');

  var firstName = name.split(' ')[0];
  print("First name : $firstName");
  print("Split name is : $splitName");
  print("Join split name : $joinSplitName");
  print("Join split name2 : $joinSplitName2");
  print("Join split name2 : $joinSplitName3");

  String csvData = "EMP-001,Kyaw Kyaw,Software Engineer";
  List<String> employeeInfo = csvData.split(",").toList();
  print("CSV Data original is  : $csvData");

  print("CSV Data is : ${employeeInfo}");

  String gfg = "Geeks1For2Geeks3is4the5best6computer7science8website.";

  // ဂဏန်း (0 မှ 9) ကို တွေ့တိုင်း ဖြတ်တောက်မည်
  List<String> result = gfg.split(RegExp(r"[0-9,A-Z]"));

  print(result);

  print(isValidEmail("aungkyaw.min@escl.com")); // အဖြေ: true
  print(isValidEmail("aungkyaw,min.com"));

  // လက်ဗွေစက်မှ ဝင်လာသော ရှုပ်ထွေးသည့် Raw Data (ID, Date, Status ရောနေသည်)
  String deviceLog =
      "[INFO] User=EMP00123 logged_at:2026-09-01T08:30:00 status:SUCCESS";

  // "EMP" ဖြင့်စပြီး ဂဏန်း ၅ လုံးပါသော ID ကိုသာ ဆွဲထုတ်မည့် ပုံစံခွက်
  RegExp idPattern = RegExp(r"EMP\d{5}");

  String? employeeId = idPattern.stringMatch(deviceLog);
  print(employeeId); // အဖြေ: EMP00123

  String bankAccount = "1122334455667788";

  // နောက်ဆုံး ၄ လုံးမှလွဲ၍ ကျန်သည့် ရှေ့က ဂဏန်းအားလုံးကို ရှာသည့် Pattern
  RegExp hidePattern = RegExp(r"\d(?=\d{4})");

  // ရှာတွေ့သမျှကို * ဖြင့် အစားထိုးမည်
  String maskedAccount = bankAccount.replaceAll(hidePattern, "*");

  print(maskedAccount); // အဖြေ: ************7788
}

bool isValidEmail(String email) {
  // @ ပါရမည်၊ .com သို့မဟုတ် .org စသည်တို့ ပါရမည် စသော စည်းကမ်းချက် Pattern
  RegExp emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  return emailRegExp.hasMatch(email);
}
