// class ini berfungsi untuk mengambil data dari remote (API)

import 'dart:convert';

import 'package:ayo_piknik/data/models/request/login_request_model.dart';
import 'package:ayo_piknik/data/models/response/login_response_model.dart';
import 'package:ayo_piknik/presentation/constants/variables.dart';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

class AuthRemoteDatasource {
  Future<Either<String, LoginResponseModel>> login(
    LoginRequestModel request_login,
  ) async {
    final response = await http.post(
      Uri.parse('${Variables.baseUrl}/api/login'),
      headers: {
        'Content-type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(request_login.toMap()),
    );

    if (response.statusCode == 200) {
      final loginResponse = LoginResponseModel.fromJson(response.body);
      return right(loginResponse);
    } else {
      return left('login failed with status code : ${response.statusCode}');
    }
  }
}
