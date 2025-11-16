import 'package:flutter/material.dart';

import '../../../../domain/avatars/models/avatar.dart';
import '../../../../l10n/localized_extensions/gender_localization.dart';

class AvatarCard extends StatelessWidget {
  final Avatar avatar;
  const AvatarCard({super.key, required this.avatar});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Image.network(
              avatar.imagePath,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.person)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                Text(avatar.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(avatar.gender.toText(context)),
                    const SizedBox(width: 8),
                    Text(avatar.age.toString()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
