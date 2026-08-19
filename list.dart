void main() {
  List? alpha = List.filled(5, "default", growable: true);

  alpha[0] = "Neon";
  alpha[2] = "Tiger Barb";
  alpha.add("Oscar"); // alpha[index] = value; $\rightarrow$ ရှိပြီးသား အခန်း (Index 0 မှ length - 1) ထဲက Data ကို ပြင်ဖို့အတွက်သာ သုံးနိုင်သည် (Growable ဖြစ်ဖြစ် မဖြစ်ဖြစ် အခန်းအသစ် တိုးမပေးပါ)။alpha.add(value); $\rightarrow$ အခန်းအသစ် တိုးပြီး Data ထည့်ချင်လျှင် သုံးရသည် (growable: true ဖြစ်မှသာ ရပါမည်)။
  alpha.addAll(["Gold Fish", "Lucky Fish"]);
  alpha.insert(1, "Galaxy");
  alpha.insertAll(2, ["Angel", "Molly"]);
  print(alpha);
  print(alpha[5]);

  int x = 3;
  int y = 3;
  var Alpha = List.generate(
    x,
    (i) => List<dynamic>.filled(y, 0),
    growable: false,
  );

  Alpha[0][1] = "Neon";
  Alpha[0][0] = 1;
  print(Alpha);

  var Alpha2 = List.generate(
    4,
    (i) => List.generate(4, (j) => List.generate(4, (k) => i + j + k)),
  );
  print(Alpha2);
}
