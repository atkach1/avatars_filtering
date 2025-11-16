import 'package:flutter/material.dart';

import 'common/avatars_query_property_filter_multiselect_screen.dart';
import '../../../application/avatars/querying/filtering/avatars_query_poses_filter_selection.dart';
import '../../../domain/avatars/entities/pose.dart';
import '../../../generated/l10n.dart';
import '../../../l10n/localized_extensions/pose_localization.dart';

class AvatarsQueryPosesFilterScreen extends StatelessWidget {
  final AvatarsQueryPosesFilterSelection filtersSelection;
  final void Function(Set<Pose>? changedSelected) onFinished;

  const AvatarsQueryPosesFilterScreen({super.key, required this.filtersSelection, required this.onFinished});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return AvatarsQueryPropertyFilterMultiselectScreen(
      title: s.avatarsPosesFilterSelectionTitle,
      available: filtersSelection.available,
      selected: filtersSelection.selected,
      propertyValueWidgetBuilder: (pose) {
        return Text(pose.toText(context));
      },
      onFinished: onFinished,
      applyActionTitle: s.avatarsFilterSelectionApplyActionTitle,
    );
  }
}
