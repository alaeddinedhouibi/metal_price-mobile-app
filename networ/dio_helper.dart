import 'package:dio/dio.dart';

class DioHelper {
  static Dio? dio;

  static void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://www.goldapi.io/api/',
        receiveDataWhenStatusError: true,
      ),
    );
  }

  static Future<Response> getData(String url) async {
    if (dio == null) {
      throw Exception('Dio is not initialized. Call DioHelper.init() first!');
    }
    dio!.options.headers = {
      'x-access-token': 'goldapi-rtxq4smg3qgmef-io',
      'Content-Type': 'application/json'
    };
    return await dio!.get(url);
  }
}