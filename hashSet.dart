import "dart:collection";

void main() {
  // ၁။ LinkedHashSet (ပုံသေ) - ထည့်သည့်အတိုင်း ထွက်သည်
  Set<String> linkedHashSet = {
    "Aung Aung",
    "Kyaw Kyaw",
    "Zaw Zaw",
    "Aung Aung", // Duplicate, ထည့်မရပါ
  };
  print(linkedHashSet);

  //၂။ HashSet - အမြန်ဆုံး၊ သို့သော် အစဉ်လိုက်မဖြစ်
  HashSet<String> hashSet = HashSet.from([
    "Orange",
    "Apple",
    "Banana",
    "Grapes",
    "Apple",
  ]); // Duplicate, ထည့်မရပါ
  print(hashSet);

// ၃။ SplayTreeSet - အလိုလို A-Z စီပေးသည်
  SplayTreeSet<String> splayTreeSet = SplayTreeSet.from([
   "A","B","G","I","Z","c","u","D","e" // Duplicate, ထည့်မရပါ
  ]);
  print(splayTreeSet);

  UnmodifiableSetView<String> unmodifiableSet = UnmodifiableSetView(linkedHashSet);
  print(unmodifiableSet);
}
