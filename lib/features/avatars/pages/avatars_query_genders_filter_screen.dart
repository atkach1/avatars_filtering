import 'package:flutter/material.dart';

import 'common/avatars_query_property_filter_multiselect_screen.dart';
import '../../../application/avatars/querying/filtering/avatars_query_genders_filter_selection.dart';
import '../../../domain/avatars/entities/gender.dart';
import '../../../generated/l10n.dart';
import '../../../l10n/localized_extensions/gender_localization.dart';

class AvatarsQueryGendersFilterScreen extends StatelessWidget {
  final AvatarsQueryGendersFilterSelection filtersSelection;
  final void Function(Set<Gender>? changedSelected) onFinished;

  const AvatarsQueryGendersFilterScreen({super.key, required this.filtersSelection, required this.onFinished});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return AvatarsQueryPropertyFilterMultiselectScreen(
      title: s.avatarsGendersFilterSelectionTitle,
      available: filtersSelection.available,
      selected: filtersSelection.selected,
      propertyValuePresentationBuilder: (gender) {
        return AvatarsQueryPropertyFilterPresentationStandard(title: gender.toText(context), subtitle: null);
      },
      onFinished: onFinished,
      applyActionTitle: s.avatarsFilterSelectionApplyActionTitle,
    );
  }
}
