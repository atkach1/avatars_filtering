import '../../../../domain/avatars/entities/pose.dart';

class AvatarsQueryPosesFilterSelection {
  final List<Pose> available;
  final Set<Pose> selected;

  const AvatarsQueryPosesFilterSelection({required this.available, required this.selected});

  AvatarsQueryPosesFilterSelection copyWith({required Set<Pose> selected}) {
    return AvatarsQueryPosesFilterSelection(available: available, selected: selected);
  }

  AvatarsQueryPosesFilterSelection toggle(Pose pose) {
    final newSelected = Set<Pose>.from(selected);
    if (newSelected.contains(pose)) {
      newSelected.remove(pose);
    } else {
      newSelected.add(pose);
    }
    return AvatarsQueryPosesFilterSelection(available: available, selected: newSelected);
  }
}
