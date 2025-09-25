import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ue_app/feature/login/data/repo/login_repo.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo loginRepo;

  LoginCubit({required this.loginRepo}) : super(LoginInitial());

  Future<void> login(String username, String password) async {
    emit(LoginLoading());
    try {
      final token = await loginRepo.login(username, password);

      if (token != null && token.isNotEmpty) {
        final prefs = await SharedPreferences.getInstance();

        // Save token securely in SharedPreferences
        await prefs.setString('token', token);

        // Save login status
        await prefs.setBool('isLoggedIn', true);

        emit(LoginSuccess(token));
      } else {
        emit(LoginFailure('Token is empty or null'));
      }
    } catch (e) {
      emit(LoginFailure(e.toString()));
    }
  }
}
