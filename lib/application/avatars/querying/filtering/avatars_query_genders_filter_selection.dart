import '../../../../domain/avatars/entities/gender.dart';

class AvatarsQueryGendersFilterSelection {
  final List<Gender> available;
  final Set<Gender> selected;

  AvatarsQueryGendersFilterSelection({required this.available, required Set<Gender> selected})
    : selected = Set.unmodifiable(selected);

  AvatarsQueryGendersFilterSelection copyWith({required Set<Gender> selected}) {
    return AvatarsQueryGendersFilterSelection(available: available, selected: Set.unmodifiable(selected));
  }

  AvatarsQueryGendersFilterSelection toggle(Gender gender) {
    final newSelected = Set<Gender>.from(selected);
    if (newSelected.contains(gender)) {
      newSelected.remove(gender);
    } else {
      newSelected.add(gender);
    }
    return AvatarsQueryGendersFilterSelection(available: available, selected: Set.unmodifiable(newSelected));
  }
}
