import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/networking/api_constant.dart';
import '../model/work_order_response.dart';

class CalfRegistrationRepo {
  final Dio dio;

  CalfRegistrationRepo({Dio? dio}) : dio = dio ?? Dio();

  Future<WorkOrderResponse> getWorkOrderData() async {
    try {
      // Get the token from SharedPreferences
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        throw Exception("لم يتم العثور على رمز الدخول (Token).");
      }

      // Make GET request with the token in Authorization header
      final response = await dio.get(
        "${ApiConstant.baseUrl}${ApiConstant.work_order}",
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      // Parse and return the response data as WorkOrderResponse model
      return WorkOrderResponse.fromJson(response.data);
    } catch (e) {
      throw Exception("حدث خطأ أثناء تحميل البيانات: ${e.toString()}");
    }
  }
}
