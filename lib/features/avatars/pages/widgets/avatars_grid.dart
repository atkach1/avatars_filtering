import 'package:flutter/material.dart';

import 'avatar_card.dart';

import '../../../../domain/avatars/models/avatar.dart';

class AvatarsGrid extends StatelessWidget {
  final List<Avatar> items;

  const AvatarsGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 3 / 4,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => AvatarCard(avatar: items[i]),
    );
  }
}
