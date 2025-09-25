import 'package:dio/dio.dart';
import 'package:ue_app/core/networking/api_client.dart';
import 'package:ue_app/core/networking/api_constant.dart';

class RegisterService {
  Future<void> register(String username, String password) async {
    try {
      final response = await ApiClient.dio.post(
        ApiConstant.register,
        data: {
          'username': username,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('Registration successful');
        return;
      } else {
        final message = response.data['message'] ?? 'Registration failed';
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
