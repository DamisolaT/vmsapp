class BranchesListResponse {
  final bool? status;
  final String? statusCode;
  final String? httpStatus;
  final String? message;
  final BranchesListData? data;
  final String? timeStamp;

  BranchesListResponse({
    this.status,
    this.statusCode,
    this.httpStatus,
    this.message,
    this.data,
    this.timeStamp,
  });

  factory BranchesListResponse.fromJson(Map<String, dynamic> json) {
    return BranchesListResponse(
      status: json['status'] as bool?,
      statusCode: json['statuscode'] as String?,
      httpStatus: json['httpStatus'] as String?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? BranchesListData.fromJson(json['data'] as Map<String, dynamic>)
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

class BranchesListData {
  final List<BranchContent>? content;
  final Pageable? pageable;
  final bool? last;
  final int? totalElements;
  final int? totalPages;
  final bool? first;
  final int? size;
  final int? number;
  final Sort? sort;
  final int? numberOfElements;
  final bool? empty;

  BranchesListData({
    this.content,
    this.pageable,
    this.last,
    this.totalElements,
    this.totalPages,
    this.first,
    this.size,
    this.number,
    this.sort,
    this.numberOfElements,
    this.empty,
  });

  factory BranchesListData.fromJson(Map<String, dynamic> json) {
    return BranchesListData(
      content: (json['content'] as List<dynamic>?)
          ?.map((e) => BranchContent.fromJson(e as Map<String, dynamic>))
          .toList(),
      pageable: json['pageable'] != null
          ? Pageable.fromJson(json['pageable'] as Map<String, dynamic>)
          : null,
      last: json['last'] as bool?,
      totalElements: json['totalElements'] as int?,
      totalPages: json['totalPages'] as int?,
      first: json['first'] as bool?,
      size: json['size'] as int?,
      number: json['number'] as int?,
      sort:
          json['sort'] != null ? Sort.fromJson(json['sort'] as Map<String, dynamic>) : null,
      numberOfElements: json['numberOfElements'] as int?,
      empty: json['empty'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'content': content?.map((e) => e.toJson()).toList(),
      'pageable': pageable?.toJson(),
      'last': last,
      'totalElements': totalElements,
      'totalPages': totalPages,
      'first': first,
      'size': size,
      'number': number,
      'sort': sort?.toJson(),
      'numberOfElements': numberOfElements,
      'empty': empty,
    };
  }
}

class BranchContent {
  final int? id;
  final int? companyId;
  final String? branchName;
  final bool? requireApproval;
  final String? branchAddress;
  final String? state;
  final String? country;
  final int? numberOfStaff;
  final int? numberOfMeetingRoom;
  final bool? active;

  BranchContent({
    this.id,
    this.companyId,
    this.branchName,
    this.requireApproval,
    this.branchAddress,
    this.state,
    this.country,
    this.numberOfStaff,
    this.numberOfMeetingRoom,
    this.active,
  });

  factory BranchContent.fromJson(Map<String, dynamic> json) {
    return BranchContent(
      id: json['id'] as int?,
      companyId: json['companyId'] as int?,
      branchName: json['branchName'] as String?,
      requireApproval: json['requireApproval'] as bool?,
      branchAddress: json['branchAddress'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      numberOfStaff: json['numberOfStaff'] as int?,
      numberOfMeetingRoom: json['numberOfMeetingRoom'] as int?,
      active: json['active'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyId': companyId,
      'branchName': branchName,
      'requireApproval': requireApproval,
      'branchAddress': branchAddress,
      'state': state,
      'country': country,
      'numberOfStaff': numberOfStaff,
      'numberOfMeetingRoom': numberOfMeetingRoom,
      'active': active,
    };
  }
}

class Pageable {
  final int? pageNumber;
  final int? pageSize;
  final Sort? sort;
  final int? offset;
  final bool? paged;
  final bool? unpaged;

  Pageable({
    this.pageNumber,
    this.pageSize,
    this.sort,
    this.offset,
    this.paged,
    this.unpaged,
  });

  factory Pageable.fromJson(Map<String, dynamic> json) {
    return Pageable(
      pageNumber: json['pageNumber'] as int?,
      pageSize: json['pageSize'] as int?,
      sort: json['sort'] != null ? Sort.fromJson(json['sort'] as Map<String, dynamic>) : null,
      offset: json['offset'] as int?,
      paged: json['paged'] as bool?,
      unpaged: json['unpaged'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'sort': sort?.toJson(),
      'offset': offset,
      'paged': paged,
      'unpaged': unpaged,
    };
  }
}

class Sort {
  final bool? empty;
  final bool? sorted;
  final bool? unsorted;

  Sort({this.empty, this.sorted, this.unsorted});

  factory Sort.fromJson(Map<String, dynamic> json) {
    return Sort(
      empty: json['empty'] as bool?,
      sorted: json['sorted'] as bool?,
      unsorted: json['unsorted'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'empty': empty,
      'sorted': sorted,
      'unsorted': unsorted,
    };
  }
}
