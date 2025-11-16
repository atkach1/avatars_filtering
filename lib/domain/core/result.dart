sealed class Result<Success, Failure> {
  const Result();
}

class SuccessResult<Success, Failure> extends Result<Success, Failure> {
  final Success success;
  const SuccessResult(this.success);
}

class FailureResult<Success, Failure> extends Result<Success, Failure> {
  final Success failure;
  const FailureResult(this.failure);
}
