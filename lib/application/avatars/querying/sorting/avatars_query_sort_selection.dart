import '../../../../domain/avatars/models/querying/sorting/avatars_query_sort.dart';
import '../../../../domain/avatars/models/querying/sorting/avatars_query_sort_field.dart';

class AvatarsQuerySortSelection implements AvatarsQuerySort {
  @override
  final AvatarsQuerySortField field;
  @override
  final bool ascending;

  const AvatarsQuerySortSelection({required this.field, required this.ascending});
}
