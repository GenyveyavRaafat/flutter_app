import 'package:dio/dio.dart';
import 'package:ue_app/core/networking/api_client.dart';
import 'package:ue_app/core/networking/api_constant.dart';

class LoginService {
  Future<String> login(String username, String password) async {
    try {
      final response = await ApiClient.dio.post(
        ApiConstant.login,
        data: {
          'username': username,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;

        if (data is Map<String, dynamic> && data.containsKey('token')) {
          final token = data['token'];
          ApiClient.setToken(token);
          return token;
        } else {
          final message = data['message'] ?? 'Login failed';
          throw message;
        }
      } else {
        final message = response.data['message'] ?? 'Login failed';
        throw message;
      }
    } on DioException catch (e) {
      final errorData = e.response?.data;

      if (errorData is Map<String, dynamic> && errorData.containsKey('message')) {
        throw errorData['message'];
      } else if (errorData is String) {
        throw errorData;
      } else {
        throw 'Unexpected error occurred';
      }
    } catch (e) {
      throw 'Unexpected error occurred: $e';
    }
  }
}
