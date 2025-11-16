import 'filtering/avatars_query_filters_selection.dart';
import 'sorting/avatars_query_sort_selection.dart';

class AvatarsQuerySelection {
  final AvatarsQueryFiltersSelection filters;
  final AvatarsQuerySortSelection sort;

  const AvatarsQuerySelection({required this.filters, required this.sort});
}
