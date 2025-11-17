// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `All avatars`
  String get avatarsScreenTitle {
    return Intl.message(
      'All avatars',
      name: 'avatarsScreenTitle',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get avatarsQueryGendersFilterTitle {
    return Intl.message(
      'Gender',
      name: 'avatarsQueryGendersFilterTitle',
      desc: '',
      args: [],
    );
  }

  /// `Gender`
  String get avatarsGendersFilterSelectionTitle {
    return Intl.message(
      'Gender',
      name: 'avatarsGendersFilterSelectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Woman`
  String get avatarGenderFemale {
    return Intl.message(
      'Woman',
      name: 'avatarGenderFemale',
      desc: '',
      args: [],
    );
  }

  /// `Men`
  String get avatarGenderMale {
    return Intl.message('Men', name: 'avatarGenderMale', desc: '', args: []);
  }

  /// `Non binary`
  String get avatarGenderNonBinary {
    return Intl.message(
      'Non binary',
      name: 'avatarGenderNonBinary',
      desc: '',
      args: [],
    );
  }

  /// `Age`
  String get avatarsQueryAgeCategoriesFilterTitle {
    return Intl.message(
      'Age',
      name: 'avatarsQueryAgeCategoriesFilterTitle',
      desc: '',
      args: [],
    );
  }

  /// `Age`
  String get avatarsAgeCategoriesFilterSelectionTitle {
    return Intl.message(
      'Age',
      name: 'avatarsAgeCategoriesFilterSelectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Young adults`
  String get avatarAgeCategoryYoungAdults {
    return Intl.message(
      'Young adults',
      name: 'avatarAgeCategoryYoungAdults',
      desc: '',
      args: [],
    );
  }

  /// `Adults`
  String get avatarAgeCategoryAdults {
    return Intl.message(
      'Adults',
      name: 'avatarAgeCategoryAdults',
      desc: '',
      args: [],
    );
  }

  /// `Middle-aged adults`
  String get avatarAgeCategoryMiddleAgedAdults {
    return Intl.message(
      'Middle-aged adults',
      name: 'avatarAgeCategoryMiddleAgedAdults',
      desc: '',
      args: [],
    );
  }

  /// `Older adults`
  String get avatarAgeCategoryOlderAdults {
    return Intl.message(
      'Older adults',
      name: 'avatarAgeCategoryOlderAdults',
      desc: '',
      args: [],
    );
  }

  /// `Pose`
  String get avatarsQueryPosesFilterTitle {
    return Intl.message(
      'Pose',
      name: 'avatarsQueryPosesFilterTitle',
      desc: '',
      args: [],
    );
  }

  /// `Pose`
  String get avatarsPosesFilterSelectionTitle {
    return Intl.message(
      'Pose',
      name: 'avatarsPosesFilterSelectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Standing`
  String get avatarPoseStanding {
    return Intl.message(
      'Standing',
      name: 'avatarPoseStanding',
      desc: '',
      args: [],
    );
  }

  /// `Sitting`
  String get avatarPoseSitting {
    return Intl.message(
      'Sitting',
      name: 'avatarPoseSitting',
      desc: '',
      args: [],
    );
  }

  /// `Selfie`
  String get avatarPoseSelfie {
    return Intl.message('Selfie', name: 'avatarPoseSelfie', desc: '', args: []);
  }

  /// `Car selfie`
  String get avatarPoseCarSelfie {
    return Intl.message(
      'Car selfie',
      name: 'avatarPoseCarSelfie',
      desc: '',
      args: [],
    );
  }

  /// `Walking`
  String get avatarPoseWaling {
    return Intl.message(
      'Walking',
      name: 'avatarPoseWaling',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get avatarsFilterSelectionApplyActionTitle {
    return Intl.message(
      'Save',
      name: 'avatarsFilterSelectionApplyActionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Nothing was found using these filters`
  String get avatarsEmptyStateMessage {
    return Intl.message(
      'Nothing was found using these filters',
      name: 'avatarsEmptyStateMessage',
      desc: '',
      args: [],
    );
  }

  /// `Clear filters`
  String get avatarsEmptyStateResetFiltersActionTitle {
    return Intl.message(
      'Clear filters',
      name: 'avatarsEmptyStateResetFiltersActionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Failed with error:\n{message}`
  String avatarsErrorStateFailureTemplate(Object message) {
    return Intl.message(
      'Failed with error:\n$message',
      name: 'avatarsErrorStateFailureTemplate',
      desc: '',
      args: [message],
    );
  }

  /// `{gender} • {age}`
  String avatarCardAdditionalInformationTemplate(Object gender, Object age) {
    return Intl.message(
      '$gender • $age',
      name: 'avatarCardAdditionalInformationTemplate',
      desc: '',
      args: [gender, age],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[Locale.fromSubtags(languageCode: 'en')];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
