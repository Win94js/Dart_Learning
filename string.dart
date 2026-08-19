void main() {
  var str = '  Dart Programming  ';
  var str1 = 'Dart';
  var str2 = 'Programming';

  print('Lowercase: ${str.toLowerCase()}');

  print('Uppercase: ${str.toUpperCase()}');
  print('Trimmed: "${str.trim()}"');

  print('Padded Left: "${str.padLeft(50, '*')}"');
  print('Index of "Dart": ${str1.indexOf("r")}');
  print('Last Index of "g": ${str1.lastIndexOf("a")}');

  String fileName = "avatar.profile.png";
  // int dotIndex = fileName.lastIndexOf('.');
  int dotIndex = fileName.indexOf('t');

  print(fileName.substring(dotIndex));

  print(
    'Replace First "Dart" with "Flutter": ${str.replaceFirst("Dart", "Flutter")}',
  );
  print('Replace All " " with "-": ${str.replaceAll("a", "-")}');
  print('Split by space: ${str.trim().split("")}');
  print('Unicode at index 2: ${str.codeUnitAt(2)}');
  print('ChartCode at index 2: ${str.codeUnitAt(2)}');
  print('Compare "Dart" & "Programming": ${str1.compareTo(str1)}');

  var rawStr = r'This is a \n raw string';
  print('Raw String: $rawStr');

  String path = r'C:\Users\Alpha\Documents\file.txt';
  print(path);
}
