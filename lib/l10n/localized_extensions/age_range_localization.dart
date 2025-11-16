import 'package:flutter/material.dart';

import '../../domain/avatars/value_objects/age_range.dart';

extension AgeRangeToText on AgeRange {
  String toText(BuildContext context) {
    return switch (this) {
      AgeToRange(:final to) => "–$to",
      AgeFromToRange(:final from, :final to) => "$from–$to",
      AgeFromRange(:final from) => "$from+",
    };
  }
}
