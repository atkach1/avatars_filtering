import 'package:flutter/material.dart';

import 'common/avatars_query_property_filter_multiselect_screen.dart';
import '../../../application/avatars/querying/filtering/avatars_query_genders_filter_selection.dart';
import '../../../domain/avatars/entities/gender.dart';

class AvatarsQueryGendersFilterScreen extends StatelessWidget {
  final AvatarsQueryGendersFilterSelection filtersSelection;
  final void Function(Set<Gender>? changedSelected) onFinished;

  const AvatarsQueryGendersFilterScreen({super.key, required this.filtersSelection, required this.onFinished});

  @override
  Widget build(BuildContext context) {
    return AvatarsQueryPropertyFilterMultiselectScreen(
      title: "Genders (localize it)",
      available: filtersSelection.available,
      selected: filtersSelection.selected,
      propertyValueWidgetBuilder: (gender) {
        return Text("${gender.toString()} (localize it)");
      },
      onFinished: (newSelected) {
        onFinished(newSelected);
      },
      applyActionTitle: "Apply (localize it)",
    );
  }
}
