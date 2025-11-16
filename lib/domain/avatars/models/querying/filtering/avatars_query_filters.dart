import 'avatars_query_ages_filter.dart';
import 'avatars_query_genders_filter.dart';
import 'avatars_query_poses_filter.dart';

class AvatarsQueryFilters {
  final AvatarsQueryGendersFilter genders;
  final AvatarsQueryAgesFilter ages;
  final AvatarsQueryPosesFilter poses;

  const AvatarsQueryFilters({required this.genders, required this.ages, required this.poses});

  bool get isEmpty {
    return genders.selected.isEmpty && ages.selectedRanges.isEmpty && poses.selected.isEmpty;
  }
}
