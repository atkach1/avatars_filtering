import 'avatar_id.dart';
import '../entities/gender.dart';
import '../entities/pose.dart';

class Avatar {
  final AvatarId id;
  final String name;
  final int age;
  final Gender gender;
  final Pose pose;

  /// absolute
  final String imagePath;

  const Avatar({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.pose,
    required this.imagePath,
  });
}
