import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../domain/avatars/models/avatar.dart';
import '../../../../generated/l10n.dart';
import '../../../../l10n/localized_extensions/gender_localization.dart';

class AvatarCard extends StatelessWidget {
  final Avatar avatar;
  final EdgeInsets padding;
  final BorderRadius borderRadius;

  const AvatarCard({super.key, required this.avatar, required this.padding, required this.borderRadius});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: borderRadius),
      child: Stack(
        children: [
          /// image
          CachedNetworkImage(
            imageUrl: avatar.imagePath,
            alignment: Alignment.center,
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
            placeholder: (_, __) => Container(color: Colors.black54),
          ),

          /// gradient over image
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withAlpha(204)],
                ),
              ),
            ),
          ),

          /// inner content
          Padding(
            padding: padding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  avatar.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      S
                          .of(context)
                          .avatarCardAdditionalInformationTemplate(
                            avatar.gender.toText(context),
                            avatar.age.toString(),
                          ),
                      style: textTheme.labelSmall?.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),

          /// transparent border
          Container(
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              border: Border.all(
                color: Colors.white.withAlpha(51), // напівпрозора рамка
                width: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
