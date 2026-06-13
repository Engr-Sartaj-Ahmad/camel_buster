import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../errors/exceptions.dart';
import '../utils/debug_print.dart';

class ApiClient {
  late final Dio _dio;
  final Map<String, int> _quotaTracker = {};

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {'Accept': 'application/json'},
      ),
    );
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          DebugPrint.api('REQUEST', '${options.method} ${options.path}');
          handler.next(options);
        },
        onResponse: (response, handler) {
          DebugPrint.api('RESPONSE', '${response.requestOptions.path}', data: 'Status: ${response.statusCode}');
          handler.next(response);
        },
        onError: (error, handler) {
          DebugPrint.error('API Error', error: error.message);
          handler.next(error);
        },
      ),
    );
  }

  Future<Response> getFootballData(String path, {Map<String, dynamic>? query}) async {
    _checkQuota('football_data');
    try {
      final response = await _dio.get(
        '${ApiConstants.footballDataBaseUrl}$path',
        queryParameters: query,
        options: Options(headers: {'X-Auth-Token': ApiConstants.footballDataToken}),
      );
      _trackQuota('football_data', response);
      return response;
    } on DioException catch (e) {
      throw _handleDioError(e, 'football_data');
    }
  }

  Future<Response> getApiSports(String path, {Map<String, dynamic>? query}) async {
    _checkQuota('api_sports');
    try {
      final response = await _dio.get(
        '${ApiConstants.apiSportsBaseUrl}$path',
        queryParameters: query,
        options: Options(headers: {'x-apisports-key': ApiConstants.apiSportsKey}),
      );
      _trackQuota('api_sports', response);
      return response;
    } on DioException catch (e) {
      throw _handleDioError(e, 'api_sports');
    }
  }

  Future<Response> getAllSports(String path, {Map<String, dynamic>? query}) async {
    _checkQuota('all_sports');
    try {
      final response = await _dio.get(
        '${ApiConstants.allSportsBaseUrl}$path',
        queryParameters: {...?query, 'APIkey': ApiConstants.allSportsKey},
      );
      _trackQuota('all_sports', response);
      return response;
    } on DioException catch (e) {
      throw _handleDioError(e, 'all_sports');
    }
  }

  Future<Response> getRaw(String url) async {
    try {
      return await _dio.get(url);
    } on DioException catch (e) {
      throw _handleDioError(e, 'raw');
    }
  }

  void _checkQuota(String apiName) {
    final remaining = _quotaTracker['${apiName}_remaining'];
    if (remaining != null && remaining <= 1) {
      throw ApiQuotaExceededException(apiName);
    }
  }

  void _trackQuota(String apiName, Response response) {
    final headers = response.headers;
    if (apiName == 'api_sports') {
      final remaining = headers.value('x-ratelimit-requests-remaining');
      if (remaining != null) {
        _quotaTracker['${apiName}_remaining'] = int.tryParse(remaining) ?? 100;
      }
    }
  }

  Exception _handleDioError(DioException e, String apiName) {
    if (e.response?.statusCode == 429) {
      return ApiQuotaExceededException(apiName);
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return NetworkException('Connection timeout');
    }
    if (e.type == DioExceptionType.connectionError) {
      return NetworkException('No internet connection');
    }
    return ServerException(e.message ?? 'Unknown error');
  }

  Map<String, int> get quotaStatus => Map.unmodifiable(_quotaTracker);
}
