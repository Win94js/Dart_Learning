class GFG {
  int? a;
  int? b;
  void set(int x, int y) {
    this.a = x;
    this.b = y;
  }

  void add() {
    if (a != null && b != null) {
      var z = a! + b!;
      print(z);
    } else {
      print("Values are not initialized.");
    }
  }
}

void main() {
  int a = 5;
  int b = a++;

  //print("a++ result :"+ " "+a); //a က int ဖြစ်နေတဲ့အတွက် String + int ကို တိုက်ရိုက် ပေါင်းခွင့်မပြုပါဘူး (JavaScript လို အလိုအလျောက် string မပြောင်းပေးပါ)။
  // print("a++ result :" + a.toString()); // ဒါက toString ကို ပြောင်းပြီး သုံးလို့ရတဲ့ ပုံစံ
  print("a++ result is : a: $a , b: $b");

  int c = 7;
  int d = ++c;
  print("++c result is : c: $c , d: $d");
  int e = d >> a;
  print(e);

  var numbers = [16, 23, 3];

  numbers.add(4);
  numbers.add(5);
  numbers.sort();

  var dotdotAry = [66, 37, 18]
    ..add(29)
    ..add(10)
    ..sort();
  print(
    "$numbers+ "
    " +$dotdotAry",
  );

  String abc = "Hello";
  double aDb = 2.3;

  print(abc is String);
  print(aDb is double);

  dynamic acb = "Hello";
  String bca = acb as String;
  print(bca);

  var g;

  // Value is assign as it is null
  g ??= a + b;

  print("Assigning value only if g is null");
  print("g??= a+b so g = $g \n");

  // Again trying to assign value to g
  g ??= a - b;
  // Value is not assign as it is not null

  print("Assigning value only if g is null");
  print("g??= a-b so g = $g");
  print("As g was not null value was not updated");

  GFG alpha1 = GFG();
  GFG alpha2 = GFG();

  alpha1.set(1, 2);
  alpha1.add();

  alpha2..set(3, 4)..add();
}
