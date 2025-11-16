import 'package:equatable/equatable.dart';

import '../../../entities/pose.dart';

class AvatarsQueryPosesFilter extends Equatable {
  final Set<Pose> selected;

  const AvatarsQueryPosesFilter({required this.selected});

  @override
  List<Object?> get props => [selected];
}
