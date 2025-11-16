import '../../../../domain/avatars/entities/pose.dart';
import '../../../../domain/avatars/models/querying/filtering/avatars_query_poses_filter.dart';

class AvatarsQueryPosesFilterSelection implements AvatarsQueryPosesFilter {
  final List<Pose> available;
  @override
  final Set<Pose> selected;

  const AvatarsQueryPosesFilterSelection({required this.available, required this.selected});

  AvatarsQueryPosesFilterSelection copyWith({required Set<Pose> selected}) {
    return AvatarsQueryPosesFilterSelection(available: available, selected: selected);
  }
}
