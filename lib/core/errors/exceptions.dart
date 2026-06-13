class ServerException implements Exception {
  final String message;
  ServerException([this.message = 'Server error occurred']);
  @override
  String toString() => message;
}

class CacheException implements Exception {
  final String message;
  CacheException([this.message = 'Cache error occurred']);
  @override
  String toString() => message;
}

class NetworkException implements Exception {
  final String message;
  NetworkException([this.message = 'Network error occurred']);
  @override
  String toString() => message;
}

class ApiQuotaExceededException implements Exception {
  final String apiName;
  ApiQuotaExceededException(this.apiName);
  @override
  String toString() => 'Quota exceeded for $apiName';
}
