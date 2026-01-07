class UserModel {
  int? userId;
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? gender;
  int? branchId;
  String? branchName;
  String? role;
  int? companyId;
  String? password; // only used when sending data, backend accepts empty

  UserModel({
    this.userId,
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.gender,
    this.branchId,
    this.branchName,
    this.role,
    this.companyId,
    this.password,
  });

  // FROM API JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['userId'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      gender: json['gender'],
      branchId: json['branchId'],
      branchName: json['branchName'],
      role: json['role'],
      companyId: json['companyId'],
      password: "", 
    );
  }

  // TO JSON (for sending request)
  Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "phoneNumber": phoneNumber,
        "gender": gender,
        "branchId": branchId,
        "role": role,
        "companyId": companyId,
        "password": password ?? "",
      };
}
