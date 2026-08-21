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

void main() {
  var user = BankAccount("Alpha Admin", 100000000);

  var deposit = user.deposit(1000000);
  print(user._balance);
  print(user.stateHolder);
  print(deposit);
}
