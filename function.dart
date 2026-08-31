int add(int a, int b) {
  int result = a + b;
  return result;
}

void alpha() {
  print("Hello Welcome from Alpha Aquarium Zone");
}

void alpha1(int a, [int? b = 20]) {
  print("a is $a");
  print("b is $b");
}

void alpha2(int a, {int? b, dynamic c, bool d = true}) {
  print("alpha2 a is : $a");
  print("alpha2 b is : $b");
  print("alpha2 c is : $c");
  print("alpha2 d is : $d");
}

void alpha3() => print("Hello Again from Alpha Aquarium Zone");

int fibonacci(int n) {
  // This is recursive function as it calls itself
  // print(n);
  return n < 2 ? n : (fibonacci(n - 1) + fibonacci(n - 2));
}

void createUser({required String userName, int age = 18, String? bio}) {
  print("User name is $userName, age is $age, bio is $bio ");
}

void fetchData({required Function(String data) onSuccess}) {
  onSuccess("Data loaded successfully!");
}

Function makeMultiplier(int multiplier) {
  return (int value) => value * multiplier;
}

Future<String> fetchUserData() async {
  await Future.delayed(Duration(seconds: 10));
  return "User:Admin";
}

Future<String> fetchUserData2() async => "Alpha User";

void createUserInfo(Function(String data) onSubmit) {
  onSubmit("User Data");
}

void sumFun(int a, int b, Function sumOpt) {
  print("Result is ${sumOpt(a,b)}");
}

void sumFun2({required int a, required int b, required Function sumOpt}) {
  print("Result is ${sumOpt(a, b)}");
}

void main() async {
  var output = add(4, 5);

  print("Output is : $output");
  alpha();
  alpha1(4, 9);
  alpha2(1, c: "hello", b: 15);

  var i = 20;
  print('fibonacci($i) = ${fibonacci(i)}');
  alpha3();
  createUser(userName: "Alpha Admin", age: 28, bio: "aquarium professional");

  fetchData(onSuccess: (data) => print("Server Response : $data"));
  // ************************************

  // Function သတ်မှတ်ချက်: void fetchData({required Function(String data) onSuccess})
  // fetchData(onSuccess: (data) { ... }); // 'onSuccess:' တပ်ရသည်

  // Function သတ်မှတ်ချက်: void fetchData(Function(String data) onSuccess)
  // fetchData((data) { ... }); // နာမည် တပ်စရာမလိုပါ

  // ************************************

  var triple = makeMultiplier(3);
  print(triple(5));

  print("Loading....");
  // String user = await fetchUserData();
  // String user2 = await fetchUserData2();
  // print(user2);

  // print(user);

  var results = await Future.wait([fetchUserData(), fetchUserData2()]);

  String user = results[0];
  String user2 = results[1];

  createUserInfo((data) => print("Server is updated with $data"));

  // print(user2);
  // print(user);

  var nameLists = ["Jo Jo", "So So", "Bar Bar", "Jun Jun", "Eeo"];

  nameLists.forEach((n) {
    print("Name List No ${nameLists.indexOf(n) + 1}: is $n");
  });

  var multiplyFunction = (a, b) async {
    return a * b;
  };
  var ans3 = await multiplyFunction(4, 5);

  print("ans3 is :$ans3");

  sumFun(3, 2, (a, b) => a + b);
  sumFun2(a: 5, b: 9, sumOpt: (a, b) => a + b + a + b);
}
