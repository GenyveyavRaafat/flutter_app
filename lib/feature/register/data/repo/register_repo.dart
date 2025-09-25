
import 'package:ue_app/feature/register/data/register_service/register_service.dart';

class RegisterRepo {
  final RegisterService registerService;

  RegisterRepo({required this.registerService});

  Future<void> register(String username, String password) async {
    try {
      await registerService.register(username, password);
    } catch (e) {
      throw Exception('$e');
    }
  }
}
