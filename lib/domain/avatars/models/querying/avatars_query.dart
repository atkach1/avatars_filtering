import 'filtering/avatars_query_filters.dart';
import 'sorting/avatars_query_sort.dart';

class AvatarsQuery {
  final AvatarsQueryFilters filters;
  final AvatarsQuerySort sort;

  const AvatarsQuery({required this.filters, required this.sort});
}
