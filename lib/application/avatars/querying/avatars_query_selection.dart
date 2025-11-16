import 'filtering/avatars_query_filters_selection.dart';
import 'sorting/avatars_query_sort_selection.dart';
import '../../../domain/avatars/models/querying/avatars_query.dart';
import '../../../domain/avatars/models/querying/filtering/avatars_query_age_ranges_filter.dart';
import '../../../domain/avatars/models/querying/filtering/avatars_query_filters.dart';
import '../../../domain/avatars/models/querying/filtering/avatars_query_genders_filter.dart';
import '../../../domain/avatars/models/querying/filtering/avatars_query_poses_filter.dart';
import '../../../domain/avatars/models/querying/sorting/avatars_query_sort.dart';

class AvatarsQuerySelection {
  final AvatarsQueryFiltersSelection filters;
  final AvatarsQuerySortSelection sort;

  const AvatarsQuerySelection({required this.filters, required this.sort});

  AvatarsQuerySelection resetFilters() {
    return AvatarsQuerySelection(filters: filters.reset(), sort: sort);
  }

  AvatarsQuerySelection copyWith({AvatarsQueryFiltersSelection? filters, AvatarsQuerySortSelection? sort}) {
    return AvatarsQuerySelection(filters: filters ?? this.filters, sort: sort ?? this.sort);
  }

  AvatarsQuery toQuery() {
    return AvatarsQuery(
      filters: AvatarsQueryFilters(
        genders: AvatarsQueryGendersFilter(selected: filters.genders.selected),
        ageRanges: AvatarsQueryAgeRangesFilter(selected: filters.ageCategories.selected.map((c) => c.range).toSet()),
        poses: AvatarsQueryPosesFilter(selected: filters.poses.selected),
      ),
      sort: AvatarsQuerySort(field: sort.field, ascending: sort.ascending),
    );
  }
}
