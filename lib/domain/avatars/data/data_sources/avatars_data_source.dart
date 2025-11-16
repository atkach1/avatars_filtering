import '../../data/dto/avatar_dto.dart';
import '../../models/querying/avatars_query.dart';

abstract class AvatarsDataSource {
  Future<List<AvatarDto>> fetch(AvatarsQuery query);
}
