import '../../entities/gender.dart';
import '../../entities/pose.dart';
import '../../models/avatar_id.dart';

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
