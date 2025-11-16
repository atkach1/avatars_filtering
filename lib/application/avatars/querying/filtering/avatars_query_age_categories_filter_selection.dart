import '../../../../domain/avatars/value_objects/age_category.dart';

class AvatarsQueryAgeCategoriesFilterSelection {
  final List<AgeCategory> available;
  final Set<AgeCategory> selected;

  const AvatarsQueryAgeCategoriesFilterSelection({required this.available, required this.selected});

  AvatarsQueryAgeCategoriesFilterSelection copyWith({required Set<AgeCategory> selected}) {
    return AvatarsQueryAgeCategoriesFilterSelection(available: available, selected: selected);
  }

  AvatarsQueryAgeCategoriesFilterSelection toggle(AgeCategory ageCategory) {
    final newSelected = Set<AgeCategory>.from(selected);
    if (newSelected.contains(ageCategory)) {
      newSelected.remove(ageCategory);
    } else {
      newSelected.add(ageCategory);
    }
    return AvatarsQueryAgeCategoriesFilterSelection(available: available, selected: newSelected);
  }
}
