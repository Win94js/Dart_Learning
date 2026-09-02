// ၁။ ကြိုတင်သတ်မှတ်ထားသော စာရင်း (စာလုံးပေါင်း လုံးဝမှားခွင့်မရှိတော့ပါ)
enum Day { monday, tuesday, wednesday, thursday, friday, saturday, sunday }

void main() {
  Day today = Day.tuesday;

  // ၂။ Switch ကြီးတစ်ခုလုံးမှ ရလာမည့်အဖြေကို status ဆိုသည့် Variable ထဲ တိုက်ရိုက်ထည့်ခြင်း
  String status = switch (today) {
    
    // => (မြှား) ကို သုံးပြီး အဖြေကို တန်းထုတ်ပေးသည်
    Day.saturday || Day.sunday => "It's the weekend!",
    
    Day.monday => "It's Monday, back to work!",
    
    // default အစား _ (Underscore) ကို သုံးရပါသည်
    _ => "It's a regular workday.", 
  };

  print(status); // အဖြေ: It's a regular workday.
}