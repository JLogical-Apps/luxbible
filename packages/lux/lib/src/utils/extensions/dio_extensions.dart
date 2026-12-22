import 'package:dio/dio.dart';
import 'package:utils_core/utils_core.dart';

extension DioExtensions on Dio {
  Future<Response> getWithRetry(String path, {Map<String, dynamic>? queryParameters, int retries = 2}) async {
    try {
      return await get(path, queryParameters: queryParameters);
    } on DioException catch (error) {
      if (retries == 0 || (error.response?.statusCode ?? 0) < 500) rethrow;

      await Future.delayed(Duration(milliseconds: 500));
      return getWithRetry(path, queryParameters: queryParameters, retries: retries - 1);
    }
  }
}

extension ResponseExtensions on Response {
  Duration? get maxAge => RegExp(r'max-age=(\d+)')
      .firstMatch(headers.value('cache-control') ?? '')
      ?.group(1)
      ?.mapIfNonNull((seconds) => Duration(seconds: int.parse(seconds)));
}
