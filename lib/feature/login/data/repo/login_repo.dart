import 'package:ue_app/feature/login/data/login_service/login_service.dart';

class LoginRepo {
  final LoginService loginService;

  LoginRepo({required this.loginService});

  Future<String?> login(String username, String password) async {
    try {
      final token = await loginService.login(username, password);
      return token;
    } catch (e) {
      throw Exception('$e');
    }
  }
}
