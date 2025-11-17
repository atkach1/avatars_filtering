import 'package:get/get.dart';

import '../controllers/avatars_controller.dart';

import '../../../application/avatars/querying/avatars_query_selection.dart';
import '../../../application/avatars/querying/filtering/avatars_query_filters_selection.dart';
import '../../../application/avatars/querying/filtering/avatars_query_age_categories_filter_selection.dart';
import '../../../application/avatars/querying/filtering/avatars_query_genders_filter_selection.dart';
import '../../../application/avatars/querying/filtering/avatars_query_poses_filter_selection.dart';
import '../../../application/avatars/querying/sorting/avatars_query_sort_selection.dart';

import '../../../domain/avatars/entities/age_category_identifier.dart';
import '../../../domain/avatars/entities/gender.dart';
import '../../../domain/avatars/entities/pose.dart';
import '../../../domain/avatars/models/querying/sorting/avatars_query_sort_field.dart';
import '../../../domain/avatars/value_objects/age_category.dart';
import '../../../domain/avatars/value_objects/age_range.dart';
import '../../../domain/avatars/repositories/avatars_repository.dart';
import '../../../domain/avatars/repositories/impl/avatars_repository_impl.dart';

import '../../../data/avatars/data_sources/avatars_data_source.dart';
import '../../../data/avatars/data_sources/impl/avatars_fake_api_data_source_impl.dart';
import '../../../data/avatars/mappers/avatar_mapper.dart';

class AvatarsBinding extends Bindings {
  @override
  void dependencies() {
    /// data source
    Get.lazyPut<AvatarsDataSource>(() => AvatarsFakeApiDataSourceImpl());

    /// mapper
    Get.lazyPut<AvatarMapper>(() => const AvatarMapper());

    /// repository
    Get.lazyPut<AvatarsRepository>(() => AvatarsRepositoryImpl(Get.find(), Get.find()));

    /// initial selection
    final initialSelection = AvatarsQuerySelection(
      filters: AvatarsQueryFiltersSelection(
        genders: AvatarsQueryGendersFilterSelection(available: Gender.values.toList(), selected: {}),
        ageCategories: AvatarsQueryAgeCategoriesFilterSelection(
          available: [
            AgeCategory(identifier: AgeCategoryIdentifier.youngAdult, range: AgeFromToRange(from: 18, to: 24)),
            AgeCategory(identifier: AgeCategoryIdentifier.adult, range: AgeFromToRange(from: 25, to: 39)),
            AgeCategory(identifier: AgeCategoryIdentifier.middleAgedAdult, range: AgeFromToRange(from: 40, to: 64)),
            AgeCategory(identifier: AgeCategoryIdentifier.olderAdult, range: AgeFromRange(from: 65)),
          ],
          selected: {},
        ),
        poses: AvatarsQueryPosesFilterSelection(available: Pose.values.toList(), selected: {}),
      ),
      sort: AvatarsQuerySortSelection(field: AvatarsQuerySortField.addedAt, ascending: true),
    );

    // controller
    Get.put<AvatarsController>(AvatarsController(initialSelection, Get.find()));
  }
}
