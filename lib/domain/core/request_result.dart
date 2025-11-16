import 'package:avatars_filtering/domain/core/result.dart';

class RequestResult<Request, Success, Failure> {
  final Request request;
  final Result<Success, Failure> result;

  const RequestResult(this.request, this.result);
}
