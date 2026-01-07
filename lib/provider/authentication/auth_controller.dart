
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:vmsmobileapplication/features/dashboard/screen/dashboard_sceen.dart';
import 'package:vmsmobileapplication/model/login_response_model.dart';
import 'package:vmsmobileapplication/provider/dashboad/dashboard_controller.dart';

import 'package:vmsmobileapplication/routes/router.dart';

import 'package:vmsmobileapplication/utils/constants/network/endpoints.dart';
import 'package:vmsmobileapplication/utils/constants/network/network_handler.dart';

class AuthController extends ChangeNotifier {
  LoginResponse? _loginResponse;
  LoginResponse? get user => _loginResponse;

  final NetworkHandler networkHandler = NetworkHandler();
  bool _isLoading = false;
  String _resMessage = '';

  bool get isLoading => _isLoading;
  String get resMessage => _resMessage;

  void registerUser({
    required String email,
    required String password,
    BuildContext? context,
  }) async {
    _isLoading = true;
    notifyListeners();

    final body = {"email": email, "password": password, "role": "string"};

    print('Catherine');

    try {
      final req = await networkHandler.post(Endpoints.registerUser, body);

      if (req.statusCode == 200 || req.statusCode == 201) {
        _isLoading = false;
        _resMessage = 'Account created';
        notifyListeners();
      } else {
        _isLoading = false;
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = 'Internet connection is not available';
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';
      notifyListeners();
    }
  }

  bool _isLoginSuccessful(Map<String, dynamic>? response) {
    return response != null && response['access_token'] != null;
  }

  // Login
  void loginUser({
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    _isLoading = true;
    notifyListeners();

    final body = {"email": email, "password": password, "role": "string"};

    try {
      final req = await networkHandler.post(Endpoints.login, body);
      _loginResponse = LoginResponse.fromJson(req);
             
      print(req);
      if (_isLoginSuccessful(req)) {
        
        
        networkHandler.setToken(_loginResponse!.accessToken);
         context.read<DashboardController>().getDashBoard(_loginResponse!.user.userId);
        _isLoading = false;
        _resMessage = 'Login successful ';
        notifyListeners();
        navigateToPage(context, DashboardScreen());
      } else {
        _isLoading = false;
        _resMessage = 'Login failed : ${req.body}';
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = 'Internet connection is not available';

      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';

      notifyListeners();
    }
  }

  void resetPassword({required String password, BuildContext? context}) async {
    _isLoading = true;
    notifyListeners();

    final body = {"password": password};

    try {
      final req = await networkHandler.post(Endpoints.resetPassword, body);
      if (req.statusCode == 200 || req.statusCode == 201) {
        _isLoading = false;
        _resMessage = 'Account created';
        notifyListeners();
      } else {
        _isLoading = false;
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = 'Internet connection is not available';
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';
      notifyListeners();
    }

    // ignore: unused_element
    void forgotPassword({required String email, BuildContext? context}) async {
      _isLoading = true;
      notifyListeners();

      // final body = {"email": email};

      try {
        final req = await networkHandler.get(Endpoints.forgotPassword);
        if (req.statusCode == 200 || req.statusCode == 201) {
          _isLoading = false;
          _resMessage = 'Account created';
          notifyListeners();
        } else {
          _isLoading = false;
          notifyListeners();
        }
      } on SocketException catch (_) {
        _isLoading = false;
        _resMessage = 'Internet connection is not available';
        notifyListeners();
      } catch (e) {
        _isLoading = false;
        _resMessage = 'Please try again';
        notifyListeners();
      }
    }
  }

  void verifyCode({required String email, BuildContext? context}) async {
    _isLoading = true;
    notifyListeners();

    // final body = {"email": email};

    try {
      final req = await networkHandler.get(Endpoints.verifyCode);
      if (req.statusCode == 200 || req.statusCode == 201) {
        _isLoading = false;
        _resMessage = 'Account created';
        notifyListeners();
      } else {
        _isLoading = false;
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = 'Internet connection is not available';
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';
      notifyListeners();
    }
  }

  void refreshToken({required String email, BuildContext? context}) async {
    _isLoading = true;
    notifyListeners();

    final body = {"email": email};

    try {
      final req = await networkHandler.post(Endpoints.refreshToken, body);
      if (req.statusCode == 200 || req.statusCode == 201) {
        _isLoading = false;
        _resMessage = 'Account created';
        notifyListeners();
      } else {
        _isLoading = false;
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = 'Internet connection is not available';
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';
      notifyListeners();
    }
  }

  void resentOtp({required String email, BuildContext? context}) async {
    _isLoading = true;
    notifyListeners();

    // final body = {"email": email};

    try {
      final req = await networkHandler.get(Endpoints.resentOtp);
      if (req.statusCode == 200 || req.statusCode == 201) {
        _isLoading = false;
        _resMessage = 'Account created';
        notifyListeners();
      } else {
        _isLoading = false;
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = 'Internet connection is not available';
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';
      notifyListeners();
    }
  }

  void notification({required String email, BuildContext? context}) async {
    _isLoading = true;
    notifyListeners();

    // final body = {"email": email};

    try {
      final req = await networkHandler.get(Endpoints.notification);
      if (req.statusCode == 200 || req.statusCode == 201) {
        _isLoading = false;
        _resMessage = 'Account created';
        notifyListeners();
      } else {
        _isLoading = false;
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = 'Internet connection is not available';
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';
      notifyListeners();
    }
  }

  void getNotifications({required String email, BuildContext? context}) async {
    _isLoading = true;
    notifyListeners();

    // final body = {"email": email};

    try {
      final req = await networkHandler.get(Endpoints.getNotifications);
      if (req.statusCode == 200 || req.statusCode == 201) {
        _isLoading = false;
        _resMessage = 'Account created';
        notifyListeners();
      } else {
        _isLoading = false;
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = 'Internet connection is not available';
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';
      notifyListeners();
    }
  }

  void notificationMark({required String email, BuildContext? context}) async {
    _isLoading = true;
    notifyListeners();

    // final body = {"email": email};

    try {
      final req = await networkHandler.get(Endpoints.notificationMark);
      if (req.statusCode == 200 || req.statusCode == 201) {
        _isLoading = false;
        _resMessage = 'Account created';
        notifyListeners();
      } else {
        _isLoading = false;
        notifyListeners();
      }
    } on SocketException catch (_) {
      _isLoading = false;
      _resMessage = 'Internet connection is not available';
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _resMessage = 'Please try again';
      notifyListeners();
    }
  }


  void logout(BuildContext context) async {
  
  await networkHandler.clearToken();

 
  _loginResponse = null;

   navigateToNextPageWithoutHistory(context, 'login');

  notifyListeners();
}

}
