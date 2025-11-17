import 'package:flutter/material.dart';

import 'avatar_card.dart';

import '../../../../domain/avatars/models/avatar.dart';

class AvatarsSliverGrid extends StatelessWidget {
  final List<Avatar> items;
  final int itemsPerRow;
  final double itemsSpacing;
  final double rowsSpacing;
  final EdgeInsets padding;
  final double cellAspectRatio;
  final EdgeInsets cellPadding;
  final BorderRadius cellBorderRadius;

  const AvatarsSliverGrid({
    required this.items,
    required this.padding,
    this.itemsPerRow = 3,
    this.itemsSpacing = 8.0,
    this.rowsSpacing = 8.0,
    this.cellAspectRatio = 0.736,
    this.cellPadding = const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
    this.cellBorderRadius = const BorderRadius.all(Radius.circular(8)),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: padding,
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: itemsPerRow,
          mainAxisSpacing: rowsSpacing,
          crossAxisSpacing: itemsSpacing,
          childAspectRatio: cellAspectRatio,
        ),
        delegate: SliverChildBuilderDelegate((context, i) {
          return AvatarCard(avatar: items[i], padding: cellPadding, borderRadius: cellBorderRadius);
        }, childCount: items.length),
      ),
    );
  }
}
