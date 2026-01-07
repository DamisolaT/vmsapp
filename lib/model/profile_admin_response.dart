class ProfileAdminResponse {
  bool? status;
  dynamic statuscode;
  dynamic httpStatus;
  String? message;
  AdminData? data;
  String? timeStamp;

  ProfileAdminResponse({
    this.status,
    this.statuscode,
    this.httpStatus,
    this.message,
    this.data,
    this.timeStamp,
  });

  factory ProfileAdminResponse.fromJson(Map<String, dynamic> json) {
    return ProfileAdminResponse(
      status: json['status'],
      statuscode: json['statuscode'],
      httpStatus: json['httpStatus'],
      message: json['message'],
      data: json['data'] != null ? AdminData.fromJson(json['data']) : null,
      timeStamp: json['timeStamp'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'statuscode': statuscode,
      'httpStatus': httpStatus,
      'message': message,
      'data': data?.toJson(),
      'timeStamp': timeStamp,
    };
  }
}

class AdminData {
  int? totalAdmin;
  int? adminInMeetings;
  String? mostVisitedAdmin;
  int? numberOfVisits;

  AdminData({
    this.totalAdmin,
    this.adminInMeetings,
    this.mostVisitedAdmin,
    this.numberOfVisits,
  });

  factory AdminData.fromJson(Map<String, dynamic> json) {
    return AdminData(
      totalAdmin: json['totalAdmin'],
      adminInMeetings: json['adminInMeetings'],
      mostVisitedAdmin: json['mostVisitedAdmin'],
      numberOfVisits: json['numberOfVisits'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalAdmin': totalAdmin,
      'adminInMeetings': adminInMeetings,
      'mostVisitedAdmin': mostVisitedAdmin,
      'numberOfVisits': numberOfVisits,
    };
  }
}
