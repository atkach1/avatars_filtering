import 'package:equatable/equatable.dart';

import '../../../value_objects/age_range.dart';

class AvatarsQueryAgeRangesFilter extends Equatable {
  final Set<AgeRange> selected;

  const AvatarsQueryAgeRangesFilter({required this.selected});

  @override
  List<Object?> get props => [selected];
}
