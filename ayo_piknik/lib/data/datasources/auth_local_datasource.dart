import 'dart:convert';

import 'package:ayo_piknik/data/models/response/login_response_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authlocaldatasource {
  Future saveAuthData(LoginResponseModel loginResponseModel) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'auth_token',
      jsonEncode(loginResponseModel.toJson()),
    );
  }


Future<LoginResponseModel?> getAuthData() async {
  final prefs = await SharedPreferences.getInstance();
  final authData = prefs.getString('auth_token');
  if (authData == null) {
    return null;
  }
  return LoginResponseModel.fromJson(jsonDecode(authData));
}

   Future<bool> isAuthDataExist() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey('auth_token');
   }


 Future removeAuthData() async {
 final prefs = await SharedPreferences.getInstance();
 await prefs.remove('auth_token');
 }
}
