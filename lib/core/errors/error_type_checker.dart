import 'dart:async';
import 'dart:io';

import 'package:ofoq/core/errors/app_exception.dart';

class ErrorTypeChecker {
  static bool isNetworkError(Object error) {
    return error is SocketException ||
        error is TimeoutException ||
        (error is AppException && error.type == AppErrorType.network);
  }
}
