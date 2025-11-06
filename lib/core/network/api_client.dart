// TODO: Setup HTTP Client
import 'package:dio/dio.dart';
import 'package:e_coommerce/core/network/api_constants.dart';

import '../../shared/services/local_storage.dart';
import '../../shared/utils/validators.dart';

class DioHelper {
  static late Dio dio;

  static Map<String, String> _buildHeaders({String? token}) {
    return {
      "Content-Type": "application/json",
      "Accept-Language": isArabic() ? 'ar' : 'en',
      "token": "${token ?? CacheHelper.getData('token')}",
    };
  }

  static Future<void> init() async {
    dio = Dio(BaseOptions(baseUrl: baseUrl, headers: _buildHeaders()));
  }

  static Future<Response> getData(String method) async {
    return await dio.get(method);
  }

  static Future<Response> postData({
    required String method,
    required dynamic data,
  }) async {
    return await dio.post(method, data: data);
  }

  static Future<Response> verifyToken({
    required String method,
    required String token,
  }) async {
    return await dio.get(
      method,
      options: Options(headers: _buildHeaders(token: token)),
    );
  }

  static Future<Response> putData({
    required String method,
    required dynamic data,
  }) async {
    return await dio.put(method, data: data);
  }

  static Future<Response> patchData({
    required String method,
    required Map<String, dynamic> data,
  }) async {
    return await dio.patch(method, data: data);
  }

  static Future<Response> deleteData({
    required String method,
    Map<String, dynamic>? data,
  }) async {
    return await dio.delete(method, data: data);
  }
}
