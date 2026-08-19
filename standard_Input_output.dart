import 'dart:io';

void main() {
  print("Enter your name:");

  String? name = stdin.readLineSync();
  print("Hello, $name! \nWelcome to Alpha Aquarium Zone.");

  print("Enter your fav number:");

  int? n = int.parse(stdin.readLineSync()!);
  print("Your fav number is : $n");

  // Printing in first way
  print("Welcome to GeeksforGeeks! // printing from print statement");

  // Printing in second way
  stdout.write("Welcome to GeeksforGeeks! // printing from stdout.write()");

  print("***************Welcome To Alpha Aquarium Zone***************");

  print("Enter Your Adult Breeding Fish Quantity:");
  int? nA = int.parse(stdin.readLineSync()!);

  print("Enter Your Paring Fish Quantity: ");
  int? nP = int.parse(stdin.readLineSync()!);

  double getQty = nA / nP;

  print("Your Total Breeding Pair is: $getQty");
}
