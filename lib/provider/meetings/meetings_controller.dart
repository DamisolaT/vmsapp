import 'package:flutter/material.dart';

import 'package:vmsmobileapplication/model/meeting_hq_response_model.dart';
import 'package:vmsmobileapplication/utils/constants/network/endpoints.dart';
import 'package:vmsmobileapplication/utils/constants/network/network_handler.dart';


class MeetingsController extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
   MeetingHqResponse? meetingHqResponse;

  Future<void> getMeetingsHQ(dynamic userId) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
     
      final res = await networkHandler.get('${Endpoints.meetingHQ}$userId');
      print('Dashboard API raw response: $res');

      if (res != null) {
        
        meetingHqResponse = MeetingHqResponse.fromJson(res);

       
        if (meetingHqResponse?.data == null) {
          errorMessage = 'No meetings data available';
        }
      } else {
        errorMessage = 'No response from server';
      }
    } catch (e) {
      print('Error fetching meetings: $e');
      errorMessage = 'An error occurred while fetching meetings data';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
