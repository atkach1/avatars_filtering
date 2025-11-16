import '../models/querying/avatars_query.dart';
import '../models/querying_results/avatars_query_result.dart';
import '../../core/failure.dart';
import '../../core/request_result.dart';

abstract class AvatarsRepository {
  Future<RequestResult<AvatarsQuery, AvatarsQueryResult, Failure>> fetch(AvatarsQuery query);
}
