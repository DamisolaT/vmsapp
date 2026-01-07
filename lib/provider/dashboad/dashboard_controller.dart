import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/model/dashboard_response_model.dart';
import 'package:vmsmobileapplication/utils/constants/network/endpoints.dart';
import 'package:vmsmobileapplication/utils/constants/network/network_handler.dart';


class DashboardController extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  DashboardResponse? dashboardResponse;

  Future<void> getDashBoard(dynamic userId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
     
      final res = await networkHandler.get('${Endpoints.dashboardHome}$userId');
      print('Dashboard API raw response: $res');

      if (res != null) {
        
        dashboardResponse = DashboardResponse.fromJson(res);

       
        if (dashboardResponse?.data == null) {
          errorMessage = 'No dashboard data available';
        }
      } else {
        errorMessage = 'No response from server';
      }
    } catch (e) {
      print('Error fetching dashboard: $e');
      errorMessage = 'An error occurred while fetching dashboard data';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
