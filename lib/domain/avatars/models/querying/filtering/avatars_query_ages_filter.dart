import '../../../value_objects/age_range.dart';

class AvatarsQueryAgesFilter {
  final Set<AgeRange> selectedRanges;

  const AvatarsQueryAgesFilter({required this.selectedRanges});
}
