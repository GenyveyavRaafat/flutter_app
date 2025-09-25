import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:ue_app/feature/register/data/repo/register_repo.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterRepo registerRepo;

  RegisterCubit({required this.registerRepo}) : super(RegisterInitial());

  Future<void> register(String username, String password) async {
    emit(RegisterLoading());
    try {
      await registerRepo.register(username, password);
      emit(RegisterSuccess()); 
    } catch (e) {
      emit(RegisterFailure(e.toString()));
    }
  }
}
