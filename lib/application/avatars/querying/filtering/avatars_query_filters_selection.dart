import 'avatars_query_age_categories_filter_selection.dart';
import 'avatars_query_genders_filter_selection.dart';
import 'avatars_query_poses_filter_selection.dart';

class AvatarsQueryFiltersSelection {
  final AvatarsQueryGendersFilterSelection genders;
  final AvatarsQueryAgeCategoriesFilterSelection ageCategories;
  final AvatarsQueryPosesFilterSelection poses;

  const AvatarsQueryFiltersSelection({required this.genders, required this.ageCategories, required this.poses});

  AvatarsQueryFiltersSelection reset() {
    return AvatarsQueryFiltersSelection(
      genders: genders.copyWith(selected: {}),
      ageCategories: ageCategories.copyWith(selected: {}),
      poses: poses.copyWith(selected: {}),
    );
  }

  AvatarsQueryFiltersSelection copyWith({
    AvatarsQueryGendersFilterSelection? genders,
    AvatarsQueryAgeCategoriesFilterSelection? ageCategories,
    AvatarsQueryPosesFilterSelection? poses,
  }) {
    return AvatarsQueryFiltersSelection(
      genders: genders ?? this.genders,
      ageCategories: ageCategories ?? this.ageCategories,
      poses: poses ?? this.poses,
    );
  }
}
