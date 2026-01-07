class BranchesResponse {
  final bool? status;
  final String? statusCode;
  final String? httpStatus;
  final String? message;
  final BranchesData? data;
  final String? timeStamp;

  BranchesResponse({
    this.status,
    this.statusCode,
    this.httpStatus,
    this.message,
    this.data,
    this.timeStamp,
  });

  factory BranchesResponse.fromJson(Map<String, dynamic> json) {
    return BranchesResponse(
      status: json['status'] as bool?,
      statusCode: json['statuscode'] as String?,
      httpStatus: json['httpStatus'] as String?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? BranchesData.fromJson(json['data'] as Map<String, dynamic>)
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

class BranchesData {
  final int? totalBranches;
  final int? activeBranches;
  final String? mostVisitedBranch;
  final int? checkIns;

  BranchesData({
    this.totalBranches,
    this.activeBranches,
    this.mostVisitedBranch,
    this.checkIns,
  });

  factory BranchesData.fromJson(Map<String, dynamic> json) {
    return BranchesData(
      totalBranches: json['totalBranches'] as int?,
      activeBranches: json['activeBranches'] as int?,
      mostVisitedBranch: json['mostVisitedBranch'] as String?,
      checkIns: json['checkIns'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalBranches': totalBranches,
      'activeBranches': activeBranches,
      'mostVisitedBranch': mostVisitedBranch,
      'checkIns': checkIns,
    };
  }
}
