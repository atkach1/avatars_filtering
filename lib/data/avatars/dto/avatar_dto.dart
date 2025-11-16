import '../../../domain/avatars/entities/gender.dart';
import '../../../domain/avatars/entities/pose.dart';
import '../../../domain/avatars/models/avatar_id.dart';

class AvatarDto {
  final AvatarId id;
  final String name;
  final int age;
  final Gender gender;
  final Pose pose;

  /// absolute
  final String imagePath;

  const AvatarDto({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.pose,
    required this.imagePath,
  });
}
