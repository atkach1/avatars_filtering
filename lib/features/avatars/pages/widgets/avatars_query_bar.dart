import 'package:flutter/material.dart';

import '../../../../application/avatars/querying/avatars_query_selection.dart';

class AvatarsQueryBar extends StatelessWidget {
  final AvatarsQuerySelection querySelection;
  final VoidCallback onFiltersGendersSelection;
  final VoidCallback onFiltersAgesSelection;
  final VoidCallback onFiltersPosesSelection;
  final VoidCallback onFiltersReset;

  const AvatarsQueryBar({
    super.key,
    required this.querySelection,
    required this.onFiltersGendersSelection,
    required this.onFiltersAgesSelection,
    required this.onFiltersPosesSelection,
    required this.onFiltersReset,
  });

  @override
  Widget build(BuildContext context) {
    final areGendersEmpty = querySelection.filters.genders.selected.isEmpty;
    final areAgesEmpty = querySelection.filters.ageCategories.selected.isEmpty;
    final arePosesEmpty = querySelection.filters.poses.selected.isEmpty;

    final areFiltersEmpty = areGendersEmpty && areAgesEmpty && arePosesEmpty;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          if (areFiltersEmpty == false) IconButton(onPressed: onFiltersReset, icon: Icon(Icons.close)),
          FilterChip(
            label: Text("gender"),
            selected: areGendersEmpty == false,
            onSelected: (_) => onFiltersGendersSelection(),
          ),
          FilterChip(
            label: Text("age category"),
            selected: areAgesEmpty == false,
            onSelected: (_) => onFiltersAgesSelection(),
          ),
          FilterChip(
            label: Text("pose"),
            selected: arePosesEmpty == false,
            onSelected: (_) => onFiltersPosesSelection(),
          ),
        ],
      ),
    );
  }
}
