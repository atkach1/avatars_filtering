import '../dto/avatar_dto.dart';
import '../../../domain/avatars/models/avatar.dart';

class AvatarMapper {
  const AvatarMapper();

  Avatar? toDomain(AvatarDto dto) {
    return Avatar(
      id: dto.id,
      name: dto.name,
      age: dto.age,
      gender: dto.gender,
      pose: dto.pose,
      imagePath: dto.imagePath,
    );
  }
}
