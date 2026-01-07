class MeetingHqResponse {
  final bool? status;
  final String? statusCode;
  final String? httpStatus;
  final String? message;
  final MeetingHqData? data;
  final String? timeStamp;

  MeetingHqResponse({
    this.status,
    this.statusCode,
    this.httpStatus,
    this.message,
    this.data,
    this.timeStamp,
  });

  factory MeetingHqResponse.fromJson(Map<String, dynamic> json) {
    return MeetingHqResponse(
      status: json['status'] as bool?,
      statusCode: json['statuscode'] as String?,
      httpStatus: json['httpStatus'] as String?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? MeetingHqData.fromJson(json['data'] as Map<String, dynamic>)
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

class MeetingHqData {
  final String? branchName;
  final int? meetingsToday;
  final int? activeMeetings;
  final String? mostUsedRoom;

  MeetingHqData({
    this.branchName,
    this.meetingsToday,
    this.activeMeetings,
    this.mostUsedRoom,
  });

  factory MeetingHqData.fromJson(Map<String, dynamic> json) {
    return MeetingHqData(
      branchName: json['branchName'] as String?,
      meetingsToday: json['meetingsToday'] as int?,
      activeMeetings: json['activeMeetings'] as int?,
      mostUsedRoom: json['mostUsedRoom'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'branchName': branchName,
      'meetingsToday': meetingsToday,
      'activeMeetings': activeMeetings,
      'mostUsedRoom': mostUsedRoom,
    };
  }
}
