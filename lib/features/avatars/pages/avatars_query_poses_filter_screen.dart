import 'package:flutter/material.dart';

import 'common/avatars_query_property_filter_multiselect_screen.dart';
import '../../../application/avatars/querying/filtering/avatars_query_poses_filter_selection.dart';
import '../../../domain/avatars/entities/pose.dart';

class AvatarsQueryPosesFilterScreen extends StatelessWidget {
  final AvatarsQueryPosesFilterSelection filtersSelection;
  final void Function(Set<Pose>? changedSelected) onFinished;

  const AvatarsQueryPosesFilterScreen({super.key, required this.filtersSelection, required this.onFinished});

  @override
  Widget build(BuildContext context) {
    return AvatarsQueryPropertyFilterMultiselectScreen(
      title: "Poses (localize it)",
      available: filtersSelection.available,
      selected: filtersSelection.selected,
      propertyValueWidgetBuilder: (pose) {
        return Text("${pose.toString()} (localize it)");
      },
      onFinished: (newSelected) {
        if (newSelected != null) {
          onFinished(newSelected);
        }
      },
      applyActionTitle: "Apply (localize it)",
    );
  }
}
