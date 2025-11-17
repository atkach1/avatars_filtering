// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(gender, age) => "${gender} • ${age}";

  static String m1(message) => "Failed with error:\n${message}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "avatarAgeCategoryAdults": MessageLookupByLibrary.simpleMessage("Adults"),
    "avatarAgeCategoryMiddleAgedAdults": MessageLookupByLibrary.simpleMessage(
      "Middle-aged adults",
    ),
    "avatarAgeCategoryOlderAdults": MessageLookupByLibrary.simpleMessage(
      "Older adults",
    ),
    "avatarAgeCategoryYoungAdults": MessageLookupByLibrary.simpleMessage(
      "Young adults",
    ),
    "avatarCardAdditionalInformationTemplate": m0,
    "avatarGenderFemale": MessageLookupByLibrary.simpleMessage("Woman"),
    "avatarGenderMale": MessageLookupByLibrary.simpleMessage("Men"),
    "avatarGenderNonBinary": MessageLookupByLibrary.simpleMessage("Non binary"),
    "avatarPoseCarSelfie": MessageLookupByLibrary.simpleMessage("Car selfie"),
    "avatarPoseSelfie": MessageLookupByLibrary.simpleMessage("Selfie"),
    "avatarPoseSitting": MessageLookupByLibrary.simpleMessage("Sitting"),
    "avatarPoseStanding": MessageLookupByLibrary.simpleMessage("Standing"),
    "avatarPoseWaling": MessageLookupByLibrary.simpleMessage("Walking"),
    "avatarsAgeCategoriesFilterSelectionTitle":
        MessageLookupByLibrary.simpleMessage("Age"),
    "avatarsEmptyStateMessage": MessageLookupByLibrary.simpleMessage(
      "Nothing was found using these filters",
    ),
    "avatarsEmptyStateResetFiltersActionTitle":
        MessageLookupByLibrary.simpleMessage("Clear filters"),
    "avatarsErrorStateFailureTemplate": m1,
    "avatarsFilterSelectionApplyActionTitle":
        MessageLookupByLibrary.simpleMessage("Save"),
    "avatarsGendersFilterSelectionTitle": MessageLookupByLibrary.simpleMessage(
      "Gender",
    ),
    "avatarsPosesFilterSelectionTitle": MessageLookupByLibrary.simpleMessage(
      "Pose",
    ),
    "avatarsQueryAgeCategoriesFilterTitle":
        MessageLookupByLibrary.simpleMessage("Age"),
    "avatarsQueryGendersFilterTitle": MessageLookupByLibrary.simpleMessage(
      "Gender",
    ),
    "avatarsQueryPosesFilterTitle": MessageLookupByLibrary.simpleMessage(
      "Pose",
    ),
    "avatarsScreenTitle": MessageLookupByLibrary.simpleMessage("All avatars"),
  };
}
