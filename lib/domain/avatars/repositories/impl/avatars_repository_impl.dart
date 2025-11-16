import 'package:avatars_filtering/data/avatars/mappers/avatar_mapper.dart';
import 'package:avatars_filtering/domain/core/result.dart';

import '../avatars_repository.dart';
import '../../models/querying/avatars_query.dart';
import '../../models/querying_results/avatars_query_result.dart';
import '../../../core/failure.dart';
import '../../../../data/avatars/data_sources/avatars_data_source.dart';

class AvatarsRepositoryImpl implements AvatarsRepository {
  final AvatarsDataSource _dataSource;
  final AvatarMapper _mapper;

  const AvatarsRepositoryImpl(this._dataSource, this._mapper);

  @override
  Future<Result<AvatarsQueryResult, Failure>> fetch(AvatarsQuery query) async {
    try {
      final dtoItems = await _dataSource.fetch(query);
      final items = dtoItems.map(_mapper.toDomain).nonNulls.toList(growable: false);
      return SuccessResult(AvatarsQueryResult(items: items));
    } catch (error, stackTrace) {
      return FailureResult(UnhandledFailure(error: error, stackTrace: stackTrace));
    }
  }
}
