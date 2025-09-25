import 'package:dio/dio.dart';
import '../../../../core/networking/api_constant.dart';
import '../model/work_order_response.dart';

class CalfRegistrationService {
  final Dio _dio = Dio();

  Future<WorkOrderResponse> fetchWorkOrderData() async {
    final response = await _dio.get('${ApiConstant.baseUrl}${ApiConstant.work_order}');
    return WorkOrderResponse.fromJson(response.data);
  }
}
