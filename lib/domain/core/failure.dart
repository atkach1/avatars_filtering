import 'package:flutter/foundation.dart';

sealed class Failure {
  const Failure();
  String toMessage();
}

class UnknownFailure extends Failure {
  final dynamic error;
  final StackTrace stackTrace;

  const UnknownFailure({required this.error, required this.stackTrace});

  @override
  String toMessage() {
    if (kDebugMode) {
      return [error.toString(), stackTrace.toString()].join("\n\n");
    } else {
      return error.toString();
    }
  }
}
