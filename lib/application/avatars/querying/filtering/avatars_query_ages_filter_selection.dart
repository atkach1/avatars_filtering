import '../../../../domain/avatars/models/querying/filtering/avatars_query_ages_filter.dart';
import '../../../../domain/avatars/value_objects/age_category.dart';
import '../../../../domain/avatars/value_objects/age_range.dart';

class AvatarsQueryAgesFilterSelection implements AvatarsQueryAgesFilter {
  final List<AgeCategory> availableCategories;
  @override
  final Set<AgeRange> selectedRanges;

  const AvatarsQueryAgesFilterSelection({required this.availableCategories, required this.selectedRanges});

  AvatarsQueryAgesFilterSelection copyWith({required Set<AgeRange> selectedRanges}) {
    return AvatarsQueryAgesFilterSelection(availableCategories: availableCategories, selectedRanges: selectedRanges);
  }
}
