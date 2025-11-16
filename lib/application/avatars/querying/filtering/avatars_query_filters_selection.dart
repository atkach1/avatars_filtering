import 'avatars_query_ages_filter_selection.dart';
import 'avatars_query_genders_filter_selection.dart';
import 'avatars_query_poses_filter_selection.dart';

class AvatarsQueryFiltersSelection {
  final AvatarsQueryGendersFilterSelection genders;
  final AvatarsQueryAgesFilterSelection ages;
  final AvatarsQueryPosesFilterSelection poses;

  const AvatarsQueryFiltersSelection({required this.genders, required this.ages, required this.poses});

  // bool get isEmpty {
  //   return genders.selected.isEmpty && ages.selectedRanges.isEmpty && poses.selected.isEmpty;
  // }
}
