import '../dto/avatar_dto.dart';
import '../../../domain/avatars/models/querying/avatars_query.dart';

abstract class AvatarsDataSource {
  Future<List<AvatarDto>> fetch(AvatarsQuery query);
}
