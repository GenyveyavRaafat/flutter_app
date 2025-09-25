import '../../data/model/work_order_response.dart';

abstract class CalfRegistrationState {}

class CalfRegistrationInitial extends CalfRegistrationState {}

class CalfRegistrationLoading extends CalfRegistrationState {}

class CalfRegistrationLoaded extends CalfRegistrationState {
  final WorkOrderResponse data;

  CalfRegistrationLoaded(this.data);
}

class CalfRegistrationError extends CalfRegistrationState {
  final String message;

  CalfRegistrationError(this.message);
}
