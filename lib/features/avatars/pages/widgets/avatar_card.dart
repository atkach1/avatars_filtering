import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../../domain/avatars/models/avatar.dart';
import '../../../../generated/l10n.dart';
import '../../../../l10n/localized_extensions/gender_localization.dart';

class AvatarCard extends StatelessWidget {
  final Avatar avatar;
  final EdgeInsets padding;
  final BorderRadius borderRadius;
  final TextStyle nameStyle;
  final TextStyle additionalStyle;

  const AvatarCard({
    super.key,
    required this.avatar,
    required this.padding,
    required this.borderRadius,
    this.nameStyle = const TextStyle(fontSize: 14, height: 1.2, fontWeight: FontWeight.w600, color: Colors.white),
    this.additionalStyle = const TextStyle(fontSize: 10, height: 1.0, fontWeight: FontWeight.w400, color: Colors.white),
  });

  @override
  Widget build(BuildContext context) {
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
                  colors: [Colors.transparent, Colors.black.withAlpha(51)],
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
                Text(avatar.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: nameStyle),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      S
                          .of(context)
                          .avatarCardAdditionalInformationTemplate(
                            avatar.gender.toText(context),
                            avatar.age.toString(),
                          ),
                      style: additionalStyle,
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
