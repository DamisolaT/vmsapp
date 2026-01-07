class DashboardResponse {
  final bool? status;
  final String? statusCode;
  final String? httpStatus;
  final String? message;
  final DashboardData? data;
  final String? timeStamp;

  DashboardResponse({
    this.status,
    this.statusCode,
    this.httpStatus,
    this.message,
    this.data,
    this.timeStamp,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) {
    return DashboardResponse(
      status: json['status'] as bool?,
      statusCode: json['statuscode'] as String?,
      httpStatus: json['httpStatus'] as String?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? DashboardData.fromJson(json['data'] as Map<String, dynamic>)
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

class DashboardData {
  final int? totalMeetings;
  final int? pastMeetingsInMonth;
  final int? totalUpcomingMeetings;
  final String? mostUsedRoom;
  final double? averageMeetingDuration;
  final double? attendanceRate;
  final String? peakMeetingTime;

  DashboardData({
    this.totalMeetings,
    this.pastMeetingsInMonth,
    this.totalUpcomingMeetings,
    this.mostUsedRoom,
    this.averageMeetingDuration,
    this.attendanceRate,
    this.peakMeetingTime,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      totalMeetings: json['totalMeetings'] as int?,
      pastMeetingsInMonth: json['pastMeetingsInMonth'] as int?,
      totalUpcomingMeetings: json['totalUpcomingMeetings'] as int?,
      mostUsedRoom: json['mostUsedRoom'] as String?,
      averageMeetingDuration:
          (json['averageMeetingDuration'] as num?)?.toDouble(),
      attendanceRate: (json['attendanceRate'] as num?)?.toDouble(),
      peakMeetingTime: json['peakMeetingTime'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalMeetings': totalMeetings,
      'pastMeetingsInMonth': pastMeetingsInMonth,
      'totalUpcomingMeetings': totalUpcomingMeetings,
      'mostUsedRoom': mostUsedRoom,
      'averageMeetingDuration': averageMeetingDuration,
      'attendanceRate': attendanceRate,
      'peakMeetingTime': peakMeetingTime,
    };
  }
}
