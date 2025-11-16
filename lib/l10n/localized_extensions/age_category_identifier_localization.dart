import 'package:flutter/material.dart';

import '../../domain/avatars/entities/age_category_identifier.dart';
import '../../generated/l10n.dart';

extension AgeCategoryIdentifierToText on AgeCategoryIdentifier {
  String toText(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      AgeCategoryIdentifier.youngAdult => s.avatarAgeCategoryYoungAdults,
      AgeCategoryIdentifier.adult => s.avatarAgeCategoryAdults,
      AgeCategoryIdentifier.middleAgedAdult => s.avatarAgeCategoryMiddleAgedAdults,
      AgeCategoryIdentifier.olderAdult => s.avatarAgeCategoryOlderAdults,
    };
  }
}
