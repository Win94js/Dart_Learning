void main() {
  for (int i = 0; i < 5; i++) {
    print("Alpha Aquarium Zone");
  }

  var nums = [01, 02, 03, 04, 05, 06, 07, 08, 09, 00];

  for (var i in nums) {
    print("Current number is : $i");
  }
  print("**************************************");
  print("");
  nums.forEach((num) => print("Multi number is : num * 2"));
  print("**************************************");

  print("");

  int i = 0;
  while (i < nums.length) {
    print("While number is : $i");
    i++;
  }
  print("**************************************");
  print("");
  var nums2 = [01, 02, 03, 04, 05, 06, 07, 08, 09, 00];

  int j = 0;
  do {
    j++;
    if (j == 04) {
      print("Do While number 4 is skipped.");

      continue;
    }
    print("Do While $j");

  } while (j <= nums2.length);



    Geek1:for(int i=0; i<3; i++)
  {
    if(i < 2)
    {
      print("You are inside the loop Geek");

      // Continue with label
      continue Geek1;
    }
    print("You are still inside the loop");
  }
}
