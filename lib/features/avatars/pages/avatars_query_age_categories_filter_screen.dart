import 'package:flutter/material.dart';

import 'common/avatars_query_property_filter_multiselect_screen.dart';
import '../../../application/avatars/querying/filtering/avatars_query_age_categories_filter_selection.dart';
import '../../../domain/avatars/value_objects/age_category.dart';

class AvatarsQueryAgeCategoriesFilterScreen extends StatelessWidget {
  final AvatarsQueryAgeCategoriesFilterSelection filtersSelection;
  final void Function(Set<AgeCategory>? changedSelected) onFinished;

  const AvatarsQueryAgeCategoriesFilterScreen({super.key, required this.filtersSelection, required this.onFinished});

  @override
  Widget build(BuildContext context) {
    return AvatarsQueryPropertyFilterMultiselectScreen(
      title: "Ages (localize it)",
      available: filtersSelection.available,
      selected: filtersSelection.selected,
      propertyValueWidgetBuilder: (ageCategory) {
        return Text("${ageCategory.identifier.toString()} (localize it)");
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
