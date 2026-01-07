class CreateUserEmployeeModel {
  final bool status;
  final String? message;
  final EmployeeData? data;
  final String? timeStamp;

  CreateUserEmployeeModel({
    required this.status,
    this.message,
    this.data,
    this.timeStamp,
  });

  factory CreateUserEmployeeModel.fromJson(Map<String, dynamic> json) {
    return CreateUserEmployeeModel(
      status: json['status'] ?? false,
      message: json['message'],
      data: json['data'] != null ? EmployeeData.fromJson(json['data']) : null,
      timeStamp: json['timeStamp'],
    );
  }
}

class EmployeeData {
  final List<Employee> content;
  final int totalElements;
  final int totalPages;
  final int numberOfElements;
  final bool last;
  final bool first;

  EmployeeData({
    required this.content,
    required this.totalElements,
    required this.totalPages,
    required this.numberOfElements,
    required this.last,
    required this.first,
  });

  factory EmployeeData.fromJson(Map<String, dynamic> json) {
    return EmployeeData(
      content: (json['content'] as List)
          .map((e) => Employee.fromJson(e))
          .toList(),
      totalElements: json['totalElements'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
      numberOfElements: json['numberOfElements'] ?? 0,
      last: json['last'] ?? false,
      first: json['first'] ?? false,
    );
  }
}

class Employee {
  final int userId;
  final String email;
  final String firstName;
  final String lastName;
  final bool status;
  final String gender;
  final bool meetingToday;
  final String phoneNumber;
  final bool emailVerified;
  final int branchId;
  final String branchName;
  final String companyName;
  final String role;
  final int companyId;
  final int categoryId;
  final DateTime? createdDate;
  final bool firstLogin;

  Employee({
    required this.userId,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.status,
    required this.gender,
    required this.meetingToday,
    required this.phoneNumber,
    required this.emailVerified,
    required this.branchId,
    required this.branchName,
    required this.companyName,
    required this.role,
    required this.companyId,
    required this.categoryId,
    required this.createdDate,
    required this.firstLogin,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      userId: json['userId'],
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      status: json['status'],
      gender: json['gender'],
      meetingToday: json['meetingToday'],
      phoneNumber: json['phoneNumber'],
      emailVerified: json['emailVerified'],
      branchId: json['branchId'],
      branchName: json['branchName'],
      companyName: json['companyName'],
      role: json['role'],
      companyId: json['companyId'],
      categoryId: json['categoryId'],
      createdDate: _parseDate(json['createdDate']),
      firstLogin: json['firstLogin'],
    );
  }
}

/// Convert array [2025, 12, 2, 14, 12, 13, 426545000] into DateTime
DateTime? _parseDate(List<dynamic>? arr) {
  if (arr == null || arr.length < 6) return null;

  return DateTime(
    arr[0], // year
    arr[1], // month
    arr[2], // day
    arr[3], // hour
    arr[4], // minute
    arr[5], // second
    arr.length > 6 ? (arr[6] ~/ 1000000) : 0, // convert nanoseconds → milliseconds
  );
}
