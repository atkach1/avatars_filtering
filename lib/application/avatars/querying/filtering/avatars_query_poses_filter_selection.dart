import '../../../../domain/avatars/entities/pose.dart';

class AvatarsQueryPosesFilterSelection {
  final List<Pose> available;
  final Set<Pose> selected;

  AvatarsQueryPosesFilterSelection({required this.available, required Set<Pose> selected})
    : selected = Set.unmodifiable(selected);

  AvatarsQueryPosesFilterSelection copyWith({required Set<Pose> selected}) {
    return AvatarsQueryPosesFilterSelection(available: available, selected: Set.unmodifiable(selected));
  }

  AvatarsQueryPosesFilterSelection toggle(Pose pose) {
    final newSelected = Set<Pose>.from(selected);
    if (newSelected.contains(pose)) {
      newSelected.remove(pose);
    } else {
      newSelected.add(pose);
    }
    return AvatarsQueryPosesFilterSelection(available: available, selected: Set.unmodifiable(newSelected));
  }
}
