import '../models/querying/avatars_query.dart';
import '../models/querying_results/avatars_query_result.dart';
import '../../core/failure.dart';
import '../../core/result.dart';

abstract class AvatarsRepository {
  Future<Result<AvatarsQueryResult, Failure>> fetch(AvatarsQuery query);
}
