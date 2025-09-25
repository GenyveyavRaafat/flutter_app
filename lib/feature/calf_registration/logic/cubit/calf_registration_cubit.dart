import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ue_app/feature/calf_registration/data/repo/calf_registration_repo.dart';
import 'package:ue_app/feature/calf_registration/data/model/work_order_response.dart';

import 'calf_registration_state.dart';

class CalfRegistrationCubit extends Cubit<CalfRegistrationState> {
  final CalfRegistrationRepo repo;

  CalfRegistrationCubit(this.repo) : super(CalfRegistrationInitial());

  Future<void> loadWorkOrderData() async {
    emit(CalfRegistrationLoading());
    try {
      final response = await repo.getWorkOrderData();
      emit(CalfRegistrationLoaded(response));
    } catch (e) {
      emit(CalfRegistrationError(e.toString()));
    }
  }
}
