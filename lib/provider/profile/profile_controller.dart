import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/model/create_user_employee_model.dart';
import 'package:vmsmobileapplication/model/profile_admin_response.dart';
import 'package:vmsmobileapplication/model/profile_employee_response_model.dart';

import 'package:vmsmobileapplication/utils/constants/network/endpoints.dart';
import 'package:vmsmobileapplication/utils/constants/network/network_handler.dart';

class ProfileController extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;

  ProfileEmployeeResponse? profileEmployeeResponse;
  ProfileAdminResponse? profileAdminResponse;

   CreateUserEmployeeModel? createUserEmployeeModel; 

   final Map<String, int> branchIds = {
  "Ado Ekiti": 1,
  "Ogbomosho": 2,
  "Osogbo": 3,
  "Ile-Ife": 4,
  "Mainland": 5,
  "Island": 6,
};


  //  Fetch Employee Profile
  Future<void> getProfileEmployee() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final res = await networkHandler.get(Endpoints.profileEmployee);
      print('Profile Employee API raw response: $res');

      if (res != null) {
        profileEmployeeResponse = ProfileEmployeeResponse.fromJson(res);

        if (profileEmployeeResponse?.data == null) {
          errorMessage = 'No employee data available';
        }
      } else {
        errorMessage = 'No response from server';
      }
    } catch (e) {
      print('Error fetching profile employee: $e');
      errorMessage = 'An error occurred while fetching employee data';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

 
  Future<void> getProfileAdmin() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final res = await networkHandler.get(Endpoints.profileAdmin);
      print('Profile Admin API raw response: $res');

      if (res != null) {
        profileAdminResponse = ProfileAdminResponse.fromJson(res);

        if (profileAdminResponse?.data == null) {
          errorMessage = 'No admin data available';
        }
      } else {
        errorMessage = 'No response from server';
      }
    } catch (e) {
      print('Error fetching profile admin: $e');
      errorMessage = 'An error occurred while fetching admin data';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getAllEmployees() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      // call your endpoint — change this if needed
      final res = await networkHandler.get(Endpoints.createUserEmployee);
      print("Get All Employees API raw response: $res");

      if (res != null) {
        createUserEmployeeModel = CreateUserEmployeeModel.fromJson(res);

        if (createUserEmployeeModel?.data?.content == null ||
            createUserEmployeeModel!.data!.content.isEmpty) {
          errorMessage = "No employees found";
        }
      } else {
        errorMessage = "No response from server";
      }
    } catch (e) {
      print("Error fetching employees: $e");
      errorMessage = "An error occurred while fetching employees";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createEmployee({
  required String firstName,
  required String lastName,
  required String email,
  required String phone,
  required String gender,
  required String branchName,
}) async {
  isLoading = true;
  notifyListeners();

  try {
    final body = {
      "firstName": firstName,
      "lastName": lastName,
      "email": email,
      "phoneNumber": phone.startsWith("+234")
          ? phone
          : "+234${phone.substring(1)}",   
      "gender": gender,
      "branchId": branchIds[branchName], 
      "role": "USER",
      "companyId": 3,
    };

    print("Sending request: $body");

    final res = await networkHandler.post(
      Endpoints.createEmployee,
      body,
    );

    print("Create Employee response: $res");

    if (res != null) {
      // backend returns {status: true/false, message: "..."}
      final status = res["status"] ?? false;
      final message = res["message"] ?? "";

      if (status == true) {
        await getAllEmployees();
        return true;
      } else {
        print("API Error: $message");
      }
    }
  } catch (e) {
    print("Error creating employee: $e");
  } finally {
    isLoading = false;
    notifyListeners();
  }

  return false;
}



}
