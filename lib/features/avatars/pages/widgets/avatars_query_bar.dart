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
    this.spacing = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    final gendersFilter = querySelection.filters.genders;
    final ageCategoriesFilter = querySelection.filters.ageCategories;
    final posesFilter = querySelection.filters.poses;

    final gendersCount = gendersFilter.selected.length;
    final agesCount = ageCategoriesFilter.selected.length;
    final posesCount = posesFilter.selected.length;

    final doesAnyFilterExist = gendersCount > 0 || agesCount > 0 || posesCount > 0;

    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: [
        /// reset filters
        if (doesAnyFilterExist)
          _FilterChip(
            label: Icon(Icons.close_rounded, size: 16),
            count: 0,
            isDropDownSupported: false,
            onTap: onFiltersReset,
          ),

        /// gender
        _FilterChip(
          label: Text(S.of(context).avatarsQueryGendersFilterTitle),
          count: gendersCount,
          isDropDownSupported: true,
          onTap: onFiltersGendersSelection,
        ),

        /// age
        _FilterChip(
          label: Text(S.of(context).avatarsQueryAgeCategoriesFilterTitle),
          count: agesCount,
          isDropDownSupported: true,
          onTap: onFiltersAgesSelection,
        ),

        /// pose
        _FilterChip(
          label: Text(S.of(context).avatarsQueryPosesFilterTitle),
          count: posesCount,
          isDropDownSupported: true,
          onTap: onFiltersPosesSelection,
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final Widget label;
  final int count;
  final bool isDropDownSupported;
  final VoidCallback onTap;

  const _FilterChip({required this.label, required this.count, required this.isDropDownSupported, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          label,
          if (count > 0) ...[const SizedBox(width: 4), _FilterBadge(count.toString())],
          if (isDropDownSupported) ...[const SizedBox(width: 8), Icon(Icons.keyboard_arrow_down_outlined, size: 16)],
        ],
      ),
      selected: false,
      onSelected: (_) => onTap(),
    );
  }
}

class _FilterBadge extends StatelessWidget {
  final String string;

  const _FilterBadge(this.string);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(color: theme.chipTheme.labelStyle?.color, shape: BoxShape.circle),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(
            string,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.chipTheme.backgroundColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
