import 'dart:math';

import '../avatars_data_source.dart';
import '../../dto/avatar_dto.dart';
import '../../../../domain/avatars/entities/gender.dart';
import '../../../../domain/avatars/entities/pose.dart';
import '../../../../domain/avatars/models/avatar_id.dart';
import '../../../../domain/avatars/models/querying/avatars_query.dart';
import '../../../../domain/avatars/models/querying/filtering/avatars_query_filters.dart';
import '../../../../domain/avatars/models/querying/sorting/avatars_query_sort.dart';
import '../../../../domain/avatars/models/querying/sorting/avatars_query_sort_field.dart';
import '../../../../domain/avatars/value_objects/age_range.dart';

class AvatarsFakeApiDataSourceImpl implements AvatarsDataSource {
  final Random _random;

  AvatarsFakeApiDataSourceImpl() : _random = Random();

  @override
  Future<List<AvatarDto>> fetch(AvatarsQuery query) async {
    /// 1. Add small fake delay
    final randomDelay = _random.nextInt(1000) + 500;
    await Future.delayed(Duration(milliseconds: randomDelay));

    /// 2. Get all items
    final allAvatars = _allAvatars();

    /// 3. Apply query to avatars
    final resultAvatars = _applyQueryToAvatars(allAvatars, query);

    /// 4. Return result
    return resultAvatars;
  }

  /// Apply query
  List<AvatarDto> _applyQueryToAvatars(List<AvatarDto> originAvatars, AvatarsQuery query) {
    var resultAvatars = originAvatars;

    /// 1. Filter
    resultAvatars = _filteredAvatars(resultAvatars, query.filters);

    /// 2. Sort
    resultAvatars = _sortedAvatars(resultAvatars, query.sort);

    /// 3. Return result
    return resultAvatars;
  }

  List<AvatarDto> _filteredAvatars(List<AvatarDto> originAvatars, AvatarsQueryFilters filters) {
    if (filters.isEmpty) {
      return originAvatars;
    }
    final filtered = originAvatars
        .where((avatar) => _isAvatarAppropriateToFilters(avatar, filters))
        .toList(growable: false);
    return filtered;
  }

  bool _isAvatarAppropriateToFilters(AvatarDto avatar, AvatarsQueryFilters filters) {
    /// 1. Check if gender is appropriate
    if (filters.genders.selected.isNotEmpty) {
      if (filters.genders.selected.contains(avatar.gender) == false) {
        return false;
      }
    }

    /// 2. Check if age is appropriate
    if (filters.ageRanges.selected.isNotEmpty) {
      if (filters.ageRanges.selected.any((ageRange) => ageRange.contains(avatar.age)) == false) {
        return false;
      }
    }

    /// 3. Check if pose is appropriate
    if (filters.poses.selected.isNotEmpty) {
      if (filters.poses.selected.contains(avatar.pose) == false) {
        return false;
      }
    }

    /// 4. Return true as default
    return true;
  }

  List<AvatarDto> _sortedAvatars(List<AvatarDto> originAvatars, AvatarsQuerySort sort) {
    switch (sort.field) {
      case AvatarsQuerySortField.name:
        final sortedAvatars = originAvatars.toList(growable: true);
        sortedAvatars.sort((a, b) => sort.ascending ? a.name.compareTo(b.name) : b.name.compareTo(a.name));
        return sortedAvatars.toList(growable: false);
    }
  }

  /// Pseudo-random generation
  List<AvatarDto> _allAvatars() {
    /// 1. Declare needed properties for generation
    const count = 100;
    final names = ["Anna", "Serhio", "Veronika", "Barbara", "Alex", "Victor"];
    final imagePaths = [
      "https://www.signivis.com/img/custom/avatars/cristina_avatar.png",
      "https://www.nicepng.com/png/detail/186-1866063_dicks-out-for-harambe-sample-avatar.png",
      "https://camo.githubusercontent.com/238055d74a4a963ecc573726f31395a1d523e264c3f17ed5316ca13e21c8a3dc/68747470733a2f2f63646e2e6a7364656c6976722e6e65742f67682f616c6f68652f617661746172732f706e672f6d656d6f5f32302e706e67",
      "https://www.signivis.com/img/custom/avatars/member-avatar-01.png",
    ];

    final genders = Gender.values;
    final ageRanges = [
      AgeToRange(to: 18),
      AgeFromToRange(from: 25, to: 39),
      AgeFromToRange(from: 40, to: 64),
      AgeFromRange(from: 65),
    ];
    final poses = Pose.values;

    /// 2. Let's exclude (Gender.male, Pose.standing, Age(25, 39) from fake data to catch empty state
    final excludingCombination = _FiltersPropertiesCombination(
      Gender.male,
      AgeFromToRange(from: 25, to: 39),
      Pose.standing,
    );

    /// 3. Let's generate all valid combinations
    final List<_RandomPropertiesCombination> possibleCombinations = [];
    for (var nameIndex = 0; nameIndex < names.length; nameIndex++) {
      for (var imagePathIndex = 0; imagePathIndex < imagePaths.length; imagePathIndex++) {
        for (var gendersIndex = 0; gendersIndex < genders.length; gendersIndex++) {
          for (var ageRangesIndex = 0; ageRangesIndex < ageRanges.length; ageRangesIndex++) {
            for (var posesIndex = 0; posesIndex < ageRanges.length; posesIndex++) {
              final combination = _RandomPropertiesCombination(
                gender: genders[gendersIndex],
                ageRange: ageRanges[ageRangesIndex],
                pose: poses[posesIndex],
                name: names[nameIndex],
                imagePath: imagePaths[imagePathIndex],
              );
              if (excludingCombination.matches(
                    gender: combination.gender,
                    ageRange: combination.ageRange,
                    pose: combination.pose,
                  ) ==
                  false) {
                possibleCombinations.add(combination);
              }
            }
          }
        }
      }
    }

    /// 4. Perform generation
    final List<AvatarDto> avatars = [];
    for (var generationIndex = 0; generationIndex < count; generationIndex++) {
      final combination = possibleCombinations[generationIndex % possibleCombinations.length];
      final age = _generateAge(combination.ageRange);
      final avatar = AvatarDto(
        id: AvatarId("avatar_$generationIndex"),
        name: combination.name,
        age: age,
        gender: combination.gender,
        pose: combination.pose,
        imagePath: combination.imagePath,
      );
      avatars.add(avatar);
    }
    return avatars;
  }

  int _generateAge(AgeRange range) {
    final int from;
    final int to;
    switch (range) {
      case AgeToRange _:
        from = 0;
        to = range.to;
      case AgeFromToRange _:
        from = range.from;
        to = range.to;
      case AgeFromRange _:
        from = range.from;
        to = 99;
    }

    int age = _random.nextInt(to - from + 1) + from;
    return age;
  }
}

class _RandomPropertiesCombination {
  final Gender gender;
  final AgeRange ageRange;
  final Pose pose;
  final String name;
  final String imagePath;

  const _RandomPropertiesCombination({
    required this.gender,
    required this.ageRange,
    required this.pose,
    required this.name,
    required this.imagePath,
  });
}

class _FiltersPropertiesCombination {
  final Gender gender;
  final AgeRange ageRange;
  final Pose pose;

  const _FiltersPropertiesCombination(this.gender, this.ageRange, this.pose);

  bool matches({required Gender gender, required AgeRange ageRange, required Pose pose}) {
    if (gender != this.gender) {
      return false;
    }
    if (ageRange != this.ageRange) {
      return false;
    }

    if (pose != this.pose) {
      return false;
    }

    return true;
  }
}
