import 'package:equatable/equatable.dart';

import 'avatars_query_sort_field.dart';

class AvatarsQuerySort extends Equatable {
  final AvatarsQuerySortField field;
  final bool ascending;

  const AvatarsQuerySort({required this.field, required this.ascending});

  @override
  List<Object?> get props => [field, ascending];
}
