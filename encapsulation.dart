class BankAccount {
  String stateHolder;
  double _balance;

  BankAccount(this.stateHolder, double initialDeposit)
    : _balance = initialDeposit;

  double get balance => _balance;
  double deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
    return _balance;
  }
}

class UserInfo {
  String user_name;
  String address;
  int phoneNumber;
  bool isActive;

  UserInfo.new(
    this.user_name,
    this.address,
    this.phoneNumber, {
    this.isActive = true,
  });
}

void main() {
  var user = BankAccount("Alpha Admin", 100000000);

  var userInfo = UserInfo("Alpha Win", "YGN", 0912345678);

  var deposit = user.deposit(1000000);
  print(user._balance);
  print(user.stateHolder);
  print(deposit);
  print("User info : ${userInfo.user_name}");
}
