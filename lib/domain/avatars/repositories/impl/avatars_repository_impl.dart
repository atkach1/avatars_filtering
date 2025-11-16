import '../avatars_repository.dart';
import '../../models/querying/avatars_query.dart';
import '../../models/querying_results/avatars_query_result.dart';
import '../../../core/failure.dart';
import '../../../core/request_result.dart';
import '../../../core/result.dart';
import '../../../../data/avatars/data_sources/avatars_data_source.dart';
import '../../../../data/avatars/mappers/avatar_mapper.dart';

class AvatarsRepositoryImpl implements AvatarsRepository {
  final AvatarsDataSource _dataSource;
  final AvatarMapper _mapper;

  const AvatarsRepositoryImpl(this._dataSource, this._mapper);

  @override
  Future<RequestResult<AvatarsQuery, AvatarsQueryResult, Failure>> fetch(AvatarsQuery query) async {
    try {
      final dtoItems = await _dataSource.fetch(query);
      final items = dtoItems.map(_mapper.toDomain).nonNulls.toList(growable: false);
      return RequestResult(query, SuccessResult(AvatarsQueryResult(items: items)));
    } catch (error, stackTrace) {
      return RequestResult(query, FailureResult(UnknownFailure(error: error, stackTrace: stackTrace)));
    }
  }
}
