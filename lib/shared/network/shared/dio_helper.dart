import 'package:dio/dio.dart';
import 'package:news_app/shared/components/constants.dart';

class DioHelper {
  static late Dio dio;
  
  /// Initialize Dio with base configuration
  static void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: NEWS_BASE_URL,
        receiveTimeout: 30000, // 30 seconds is more reasonable
        connectTimeout: 30000,
        receiveDataWhenStatusError: true,
      )
    );
  }
  
  /// Make a GET request to the specified endpoint
  /// 
  /// [url] - API endpoint
  /// [query] - Query parameters
  static Future<Response> getData({
    required String url,
    required Map<String, dynamic> query,
  }) async {
    try {
      // Simulate network delay for development
      return await Future.delayed(
        const Duration(milliseconds: 1000), 
        () => dio.get(url, queryParameters: query)
      );
    } catch (error) {
      rethrow; // Let the caller handle the error
    }
  }
}
