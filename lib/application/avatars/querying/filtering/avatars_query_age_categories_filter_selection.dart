import '../../../../domain/avatars/value_objects/age_category.dart';

class AvatarsQueryAgeCategoriesFilterSelection {
  final List<AgeCategory> available;
  final Set<AgeCategory> selected;

  AvatarsQueryAgeCategoriesFilterSelection({required this.available, required Set<AgeCategory> selected})
    : selected = Set.unmodifiable(selected);

  AvatarsQueryAgeCategoriesFilterSelection copyWith({required Set<AgeCategory> selected}) {
    return AvatarsQueryAgeCategoriesFilterSelection(available: available, selected: Set.unmodifiable(selected));
  }

  AvatarsQueryAgeCategoriesFilterSelection toggle(AgeCategory ageCategory) {
    final newSelected = Set<AgeCategory>.from(selected);
    if (newSelected.contains(ageCategory)) {
      newSelected.remove(ageCategory);
    } else {
      newSelected.add(ageCategory);
    }
    return AvatarsQueryAgeCategoriesFilterSelection(available: available, selected: Set.unmodifiable(newSelected));
  }
}
