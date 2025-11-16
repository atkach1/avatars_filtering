import 'package:equatable/equatable.dart';

import 'filtering/avatars_query_filters.dart';
import 'sorting/avatars_query_sort.dart';

class AvatarsQuery extends Equatable {
  final AvatarsQueryFilters filters;
  final AvatarsQuerySort sort;

  const AvatarsQuery({required this.filters, required this.sort});

  @override
  List<Object?> get props => [filters, sort];
}
