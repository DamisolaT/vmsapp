class ProfileEmployeeResponse {
  final bool? status;
  final String? statusCode;
  final String? httpStatus;
  final String? message;
  final EmployeeSummaryData? data;
  final String? timeStamp;

  ProfileEmployeeResponse({
    this.status,
    this.statusCode,
    this.httpStatus,
    this.message,
    this.data,
    this.timeStamp,
  });

  factory ProfileEmployeeResponse.fromJson(Map<String, dynamic> json) {
    return ProfileEmployeeResponse(
      status: json['status'] as bool?,
      statusCode: json['statuscode'] as String?,
      httpStatus: json['httpStatus'] as String?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? EmployeeSummaryData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
      timeStamp: json['timeStamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statuscode': statusCode,
      'httpStatus': httpStatus,
      'message': message,
      'data': data?.toJson(),
      'timeStamp': timeStamp,
    };
  }
}

class EmployeeSummaryData {
  final int? totalEmployees;
  final int? employeesInMeeting;
  final String? mostVisitedEmployee;
  final int? numberOfVisits;

  EmployeeSummaryData({
    this.totalEmployees,
    this.employeesInMeeting,
    this.mostVisitedEmployee,
    this.numberOfVisits,
  });

  factory EmployeeSummaryData.fromJson(Map<String, dynamic> json) {
    return EmployeeSummaryData(
      totalEmployees: json['totalEmployees'] as int?,
      employeesInMeeting: json['employeesInMeeting'] as int?,
      mostVisitedEmployee: json['mostVisitedEmployee'] as String?,
      numberOfVisits: json['numberOfVisits'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalEmployees': totalEmployees,
      'employeesInMeeting': employeesInMeeting,
      'mostVisitedEmployee': mostVisitedEmployee,
      'numberOfVisits': numberOfVisits,
    };
  }
}
