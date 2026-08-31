import "dart:math";

void main() {
  List<int> salaries = [10000, 700000, 700000, 20000, 30000, 40000, 50000];
  int maxSalary = salaries[0];
  for (int i = 0; i < salaries.length; i++) {
    if (salaries[i] > maxSalary) {
      maxSalary = salaries[i];
    }
  }
  print('max salary : $maxSalary');
  print("====================================");

  salaries.sort();
  int mxSalary = salaries.first;
  int miSalary = salaries.last;
  print("mxSalary :$mxSalary, minSalary: $miSalary");
  print("====================================");

  List<int> salaries2 = [
    103000,
    7000300,
    7000100,
    200300,
    3230000,
    240000,
    550000,
  ];

  salaries2.forEach((salary) {
    if (salary > maxSalary) maxSalary = salary;
  });
  print("====================================");

  print(maxSalary);

  int maxSalary2 = salaries2.reduce((curr, next) => curr < next ? curr : next);
  print("Max salary 2 is : $maxSalary2");
  print("====================================");

  int maxDSalary = salaries2.reduce(max);
  int minDSalary = salaries2.reduce(min);
  print("With dart reduce : $maxDSalary, $minDSalary");
  print("====================================");

  int maxFoldSalary = salaries2.fold(
    0,
    (curr, next) => curr > next ? curr : next,
  );
  print("By using fold without dart : $maxFoldSalary");

  print("====================================");
  int maxDartFoldSalary = salaries2.fold(0, max);
  int minDatFoldSalary = salaries2.fold(0, min);
  print("By using fold with dart : $maxDartFoldSalary , $minDatFoldSalary");

  print("====================================");

  // dart ရဲ့ collection package ကို သုံးပြီး min, max value ရှာခြင်း
  // import 'package:collection/collection.dart';

  // List<int> salaries = [450000, 300000, 800000, 250000, 600000];

  // print(salaries.max); // 800000
  // print(salaries.min); // 250000
}
