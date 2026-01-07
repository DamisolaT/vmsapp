class LoginResponse {
  final User user;
  final int expirationTime;
  final String accessToken;
  final String refreshToken;

  LoginResponse({
    required this.user,
    required this.expirationTime,
    required this.accessToken,
    required this.refreshToken,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      user: User.fromJson(json['user']),
      expirationTime: json['expirationTime'],
      accessToken: json['access_token'],
      refreshToken: json['refresh_token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'expirationTime': expirationTime,
      'access_token': accessToken,
      'refresh_token': refreshToken,
    };
  }
}

class User {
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
  final DateTime createdDate;
  final bool firstLogin;

  User({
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

  factory User.fromJson(Map<String, dynamic> json) {
    // The 'createdDate' is a list like [2025, 7, 22, 11, 19, 13, 73120000]
    List createdDateList = json['createdDate'];
    DateTime createdDate = DateTime(
      createdDateList[0],
      createdDateList[1],
      createdDateList[2],
      createdDateList[3],
      createdDateList[4],
      createdDateList[5],
      createdDateList[6],
    );

    return User(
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
      createdDate: createdDate,
      firstLogin: json['firstLogin'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'status': status,
      'gender': gender,
      'meetingToday': meetingToday,
      'phoneNumber': phoneNumber,
      'emailVerified': emailVerified,
      'branchId': branchId,
      'branchName': branchName,
      'companyName': companyName,
      'role': role,
      'companyId': companyId,
      'categoryId': categoryId,
      'createdDate': [
        createdDate.year,
        createdDate.month,
        createdDate.day,
        createdDate.hour,
        createdDate.minute,
        createdDate.second,
        createdDate.millisecond,
      ],
      'firstLogin': firstLogin,
    };
  }
}
