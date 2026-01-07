import 'package:flutter/material.dart';

import 'package:vmsmobileapplication/model/branches_response_model.dart';


import 'package:vmsmobileapplication/utils/constants/network/endpoints.dart';
import 'package:vmsmobileapplication/utils/constants/network/network_handler.dart';


class BranchesController extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  
  BranchesResponse?branchesResponse;
  //BranchesListResponse?branchesListResponse;

  Future<void> getBranches(dynamic userId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      
      final res = await networkHandler.get('${Endpoints.branches}$userId');
      print('Branches API raw response: $res');

      if (res != null) {
      
        branchesResponse = BranchesResponse.fromJson(res);

       
        if (branchesResponse?.data == null) {
          errorMessage = 'No branches data available';
        }
      } else {
        errorMessage = 'No response from server';
      }
    } catch (e) {
      print('Error fetching dashboard: $e');
      errorMessage = 'An error occurred while fetching branches data';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  // Future<void> getBranchesList(dynamic userId) async {
  //   isLoading = true;
  //   errorMessage = null;
  //   notifyListeners();

  //   try {
      
  //     final res = await networkHandler.get('${Endpoints.branchesList}$userId');
  //     print('Branches API raw response: $res');

  //     if (res != null) {
      
  //       branchesListResponse = BranchesListResponse.fromJson(res);

       
  //       if (branchesListResponse?.data == null) {
  //         errorMessage = 'No branches data available';
  //       }
  //     } else {
  //       errorMessage = 'No response from server';
  //     }
  //   } catch (e) {
  //     print('Error fetching dashboard: $e');
  //     errorMessage = 'An error occurred while fetching branches data';
  //   } finally {
  //     isLoading = false;
  //     notifyListeners();
  //   }
  // }
  
}
