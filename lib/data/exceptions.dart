class AppExceptions implements Exception {
  final _message;
  final _prefix;

  AppExceptions(this._message, this._prefix);

  @override
  String toString() => '$_prefix: $_message';
}

class InternetException extends AppExceptions {
  InternetException([String? message])
    : super(message ?? 'No Internet connection', 'InternetException');
}

class RequestTimeoutException extends AppExceptions {
  RequestTimeoutException([String? message])
    : super(message ?? 'Request timed out', 'RequestTimeoutException');
}

class ServerException extends AppExceptions {
  ServerException([String? message])
    : super(message ?? 'Internal Server Error', 'ServerException');
}

class InvalidUrlException extends AppExceptions {
  InvalidUrlException([String? message])
    : super(message ?? 'Invalid URL', 'InvalidUrlException');
}
