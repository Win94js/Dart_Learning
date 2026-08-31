void main() {
  DateTime currentDateTime = DateTime.now();
  print("Current Date Time : $currentDateTime");

  DateTime y2KDate = DateTime(2000);
  print("Representative Date (Jan 1, 2000) : $y2KDate");

  y2KDate = DateTime(1, 2, 2000);
  print("Specific Date (Jan 2, 2000): $y2KDate");

  // Create a DateTime object using UTC (Coordinated Universal Time).
  y2KDate = DateTime.utc(2000);
  print("Y2K Date (UTC, Jan 1, 2000): $y2KDate");

  // Create a DateTime object using milliseconds since the Unix epoch (January 1, 1970).
  y2KDate = DateTime.fromMicrosecondsSinceEpoch(946684800000, isUtc: true);
  print("Y2K Date from Unix Timestamp (UTC): $y2KDate");

  // Parse an ISO 8601 formatted date string
  y2KDate = DateTime.parse('2000-01-01T00:00:00Z');
  print("Y2K Date from ISO 8601 String: $y2KDate");

  // Create a DateTime object representing January 1, 2000, in UTC.
  DateTime y2kDateUtc = DateTime.utc(2000);
  // Check if the milliseconds since Unix epoch for Y2K equals 946684800000.
  print("Y2K UTC Date Matches Expected Timestamp:");
  print("${y2kDateUtc.millisecondsSinceEpoch == 946684800000}");

  DateTime y2001DateUtc = y2kDateUtc.add(Duration(days: 366));
  print("Year after adding 366 days:"); // Should print true
  print("${y2001DateUtc.year == 2001}");

  DateTime december2000Date = y2001DateUtc.subtract(Duration(days: 30));
  assert(december2000Date.year == 2000);
  // Check if the month is December.
  print("Month after subtracting 30 days:"); // Should print true
  print("${december2000Date.month == 12}");

  // Calculate the difference between Y2K (2000-01-01) and Y2001 (2001-01-01).
  Duration dateDifference = y2001DateUtc.difference(y2kDateUtc);

  // Print if the difference in days is 366 (since 2000 was a leap year).
  print("Difference in days between Y2K and Y2001:"); // Should print true
  print("${dateDifference.inDays == 366}");

  // Create a DateTime object representing the Unix epoch (January 1, 1970, UTC).
  DateTime unixEpochDate = DateTime.utc(1970);
  // Check if the milliseconds since Unix epoch for 1970-01-01 is 0.
  print("Unix Epoch Date Matches Expected Timestamp:");
  print("${unixEpochDate.millisecondsSinceEpoch == 0}");

  DateTime isExpired = DateTime(2026, 08, 27, 15, 32, 00);
  DateTime currentDate = DateTime.now();

  if (currentDate.isAfter(isExpired)) {
    print("Token is expired");
    print("Expired since ${currentDate.difference(isExpired)}");
    Duration diff = currentDate.difference(isExpired);
    int days = diff.inDays;
    int hours = diff.inHours % 24;
    int minutes = diff.inMinutes % 60;
    int seconds = diff.inSeconds % 60;
    print("Expired since: $days ${days >1 ? 'Days' : 'Day'}  $hours ${hours > 1 ?'hours' : 'hour'} $minutes ${minutes > 1? 'minutes':'minute'} $seconds ${seconds > 1 ? 'seconds' : 'second'} ");
  } else {
    print("Token is valid");
  }
  ;

  print("Is expired date : $isExpired");
}
