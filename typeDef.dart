void performCheckIn(
  String empId,
  void Function(bool isSuccess, String message) onResult,
) {
  // Check-in လုပ်ငန်းစဉ်များ...
  onResult(true, "Check-in Success");
}

typedef CheckInCallback = void Function(bool isSuccess, String message);
void performCheckIn2(String empId, CheckInCallback onResult) {
  // Check-in လုပ်ငန်းစဉ်များ...
  onResult(true, "Check-in Success");
}

typedef EmployeeJson = Map<String, dynamic>;
typedef EmployeeName = String;
void main() {
  performCheckIn("EMP001", (isSuccess, message) {
    if (isSuccess) {
      print("Check-in Success: $message");
    } else {
      print("Check-in Failed: $message");
    }
  });

  performCheckIn2("EMP002", (isSuccess, message) {
    if (isSuccess) {
      print("Check-in Success: $message");
    } else {
      print("Check-in Failed: $message");
    }
  });

  EmployeeJson empData = {
    "id": "EMP001",
    "name": "Aung Aung",
    "department": "IT",
    "salary": 500000,
  };

  //ဒါ typedef မသုံးဘဲ အဲဒီလို Map<String, dynamic> ကို တိုက်ရိုက်သုံးလို့ရပါတယ်။
  // Map<String, dynamic> empData = {
  //   "id": "EMP-001",
  //   "name": "Aung Aung",
  // };

  EmployeeName empName = "Aung Aung";

  print("Employee Name: $empName");

  print("Employee Data: $empData");
  List<EmployeeJson> employees = [
    {
      "id": "EMP001",
      "name": "Aung Aung",
      "department": "IT",
      "salary": 500000,
    },
    {
      "id": "EMP002",
      "name": "Kyaw Kyaw",
      "department": "HR",
      "salary": 400000,
    },
  ];
  
  print("Employees: $employees");
}
