import '../../../../domain/avatars/models/querying/sorting/avatars_query_sort_field.dart';

class AvatarsQuerySortSelection {
  final AvatarsQuerySortField field;
  final bool ascending;

  const AvatarsQuerySortSelection({required this.field, required this.ascending});
}
