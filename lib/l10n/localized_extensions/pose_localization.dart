import 'package:flutter/material.dart';

import '../../domain/avatars/entities/pose.dart';
import '../../generated/l10n.dart';

extension PoseToText on Pose {
  String toText(BuildContext context) {
    final s = S.of(context);
    return switch (this) {
      Pose.standing => s.avatarPoseStanding,
      Pose.sitting => s.avatarPoseSitting,
      Pose.selfie => s.avatarPoseSelfie,
      Pose.carSelfie => s.avatarPoseCarSelfie,
      Pose.walking => s.avatarPoseWaling,
    };
  }
}
