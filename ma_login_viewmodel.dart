import 'package:chopper/chopper.dart';
import 'package:flutter/material.dart';
import 'package:ls_application/generated/auth_api.models.swagger.dart';
import 'package:ls_application/ma_movie_app/ma_movie_screens/ma_login_screen/ma_login_repository.dart';
import 'package:ls_application/ma_movie_app/ma_sharedpreference/ma_sharedpreference.dart';
import 'package:ls_application/ma_movie_app/ma_utils/ma_string.dart';

class MALoginViewmodel extends ChangeNotifier {
  bool isValid(String value) {
    return value.trim().isNotEmpty;
  }

  final MALoginRepository _repository = MALoginRepository();

  bool isLoading = false;
  String? errorMessage;

  Future<bool> login(String email, String password) async {
    isLoading = true;
    notifyListeners();

    try {
      final user = UsersLogInPost$RequestBody$User(
        email: email,
        password: password,
      );
      final response = await _repository.login(userResponse: user);
      isLoading = false;
      notifyListeners();
      if (response.isSuccessful && response.body != null) {
        await MASharedPreference.setIsLoggedIn(true);
        final String authToken = response.body!.accessToken!;
        await MASharedPreference.saveToken(authToken: authToken!);

        return true;
      } else {
        errorMessage = MAString.tvInvalid;
        return false;
      }
    } catch (e) {
      isLoading = false;
      errorMessage = MAString.tvSomethingWenthWrong;
      notifyListeners();
      return false;
    }
  }
}
