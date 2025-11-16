import 'package:flutter/material.dart';

import 'common/avatars_query_property_filter_multiselect_screen.dart';
import '../../../application/avatars/querying/filtering/avatars_query_age_categories_filter_selection.dart';
import '../../../domain/avatars/value_objects/age_category.dart';
import '../../../generated/l10n.dart';
import '../../../l10n/localized_extensions/age_category_identifier_localization.dart';
import '../../../l10n/localized_extensions/age_range_localization.dart';

class AvatarsQueryAgeCategoriesFilterScreen extends StatelessWidget {
  final AvatarsQueryAgeCategoriesFilterSelection filtersSelection;
  final void Function(Set<AgeCategory>? changedSelected) onFinished;

  const AvatarsQueryAgeCategoriesFilterScreen({super.key, required this.filtersSelection, required this.onFinished});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return AvatarsQueryPropertyFilterMultiselectScreen(
      title: s.avatarsGendersFilterSelectionTitle,
      available: filtersSelection.available,
      selected: filtersSelection.selected,
      propertyValueWidgetBuilder: (ageCategory) {
        return Column(
          children: [
            Text(ageCategory.identifier.toText(context)),
            const SizedBox(height: 4),
            Text(ageCategory.range.toText(context)),
          ],
        );
      },
      onFinished: onFinished,
      applyActionTitle: s.avatarsFilterSelectionApplyActionTitle,
    );
  }
}
