import 'package:flutter/material.dart';

import '../../domain/avatars/entities/gender.dart';
import '../../generated/l10n.dart';

extension GenderToText on Gender {
  String toText(BuildContext context) {
    switch (this) {
      case Gender.male:
        return S.of(context).avatarGenderMale;
      case Gender.female:
        return S.of(context).avatarGenderFemale;
      case Gender.nonBinary:
        return S.of(context).avatarGenderNonBinary;
    }
  }
}
