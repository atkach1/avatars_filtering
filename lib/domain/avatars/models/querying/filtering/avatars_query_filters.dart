import 'package:equatable/equatable.dart';

import 'avatars_query_age_ranges_filter.dart';
import 'avatars_query_genders_filter.dart';
import 'avatars_query_poses_filter.dart';

class AvatarsQueryFilters extends Equatable {
  final AvatarsQueryGendersFilter genders;
  final AvatarsQueryAgeRangesFilter ageRanges;
  final AvatarsQueryPosesFilter poses;

  const AvatarsQueryFilters({required this.genders, required this.ageRanges, required this.poses});

  bool get isEmpty {
    return genders.selected.isEmpty && ageRanges.selected.isEmpty && poses.selected.isEmpty;
  }

  @override
  List<Object?> get props => [genders, ageRanges, poses];
}
