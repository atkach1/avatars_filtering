import 'package:flutter/foundation.dart';

sealed class Failure {
  const Failure();
  String toMessage();
}

class UnhandledFailure extends Failure {
  final dynamic error;
  final StackTrace stackTrace;

  const UnhandledFailure({required this.error, required this.stackTrace});

  @override
  String toMessage() {
    if (kDebugMode) {
      return [error.toString(), stackTrace.toString()].join("\n");
    } else {
      return error.toString();
    }
  }
}
