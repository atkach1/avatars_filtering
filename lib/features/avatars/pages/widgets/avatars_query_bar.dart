import 'package:flutter/material.dart';

import '../../../../application/avatars/querying/avatars_query_selection.dart';
import '../../../../generated/l10n.dart';

class AvatarsQueryBar extends StatelessWidget {
  final AvatarsQuerySelection querySelection;
  final VoidCallback onFiltersGendersSelection;
  final VoidCallback onFiltersAgesSelection;
  final VoidCallback onFiltersPosesSelection;
  final VoidCallback onFiltersReset;
  final double spacing;

  const AvatarsQueryBar({
    super.key,
    required this.querySelection,
    required this.onFiltersGendersSelection,
    required this.onFiltersAgesSelection,
    required this.onFiltersPosesSelection,
    required this.onFiltersReset,
    this.spacing = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    final areGendersEmpty = querySelection.filters.genders.selected.isEmpty;
    final areAgesEmpty = querySelection.filters.ageCategories.selected.isEmpty;
    final arePosesEmpty = querySelection.filters.poses.selected.isEmpty;

    final areFiltersEmpty = areGendersEmpty && areAgesEmpty && arePosesEmpty;

    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: [
        if (areFiltersEmpty == false) IconButton(onPressed: onFiltersReset, icon: Icon(Icons.close)),
        Container(
          color: Colors.yellow,
          child: FilterChip(
            label: Text(S.of(context).avatarsQueryGendersFilterTitle),
            selected: areGendersEmpty == false,
            onSelected: (_) => onFiltersGendersSelection(),
          ),
        ),
        FilterChip(
          label: Text(S.of(context).avatarsQueryAgeCategoriesFilterTitle),
          selected: areAgesEmpty == false,
          onSelected: (_) => onFiltersAgesSelection(),
        ),
        FilterChip(
          label: Text(S.of(context).avatarsQueryPosesFilterTitle),
          selected: arePosesEmpty == false,
          onSelected: (_) => onFiltersPosesSelection(),
        ),
      ],
    );
  }
}
