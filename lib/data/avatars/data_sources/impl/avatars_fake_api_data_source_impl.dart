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

    /// 2. Maybe it's time to throw the error?
    final isErrorTime = _random.nextInt(10) == 6;
    if (isErrorTime) {
      throw UnsupportedError(
        "This is time to show how error state handling works.\nChoose any other filter options and start again.\nTo see empty state select (men, 25-39, standing) filters.",
      );
    }

    /// 3. Get all items
    final allAvatars = _allAvatars;

    /// 4. Apply query to avatars
    final resultAvatars = _applyQueryToAvatars(allAvatars, query);

    /// 5. Return result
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
  late final List<AvatarDto> _allAvatars = _generateAllAvatars();
  List<AvatarDto> _generateAllAvatars() {
    /// 1. Declare needed properties for generation
    const count = 100;
    final List<_GenderDependentValue> names = [
      _GenderDependentValue("Anna", supportedGenders: {Gender.female, Gender.nonBinary}),
      _GenderDependentValue("Veronika", supportedGenders: {Gender.female, Gender.nonBinary}),
      _GenderDependentValue("Barbara", supportedGenders: {Gender.female, Gender.nonBinary}),
      _GenderDependentValue("Alex", supportedGenders: {Gender.male, Gender.nonBinary}),
      _GenderDependentValue("Victor", supportedGenders: {Gender.male, Gender.nonBinary}),
      _GenderDependentValue("Serhio", supportedGenders: {Gender.male, Gender.nonBinary}),
    ];
    final List<_GenderDependentValue> imagePaths = [
      _GenderDependentValue(
        "https://www.signivis.com/img/custom/avatars/cristina_avatar.png",
        supportedGenders: {Gender.female},
      ),
      _GenderDependentValue(
        "https://img.freepik.com/free-vector/smiling-woman-with-braided-hair_1308-174961.jpg?semt=ais_hybrid&w=740&q=80",
        supportedGenders: {Gender.female},
      ),
      _GenderDependentValue(
        "https://img.freepik.com/free-vector/cheerful-girl-cute-yellow-dresses_24877-81517.jpg?semt=ais_hybrid&w=740&q=80",
        supportedGenders: {Gender.female},
      ),
      _GenderDependentValue(
        "https://www.shutterstock.com/image-vector/black-woman-smiling-portrait-vector-600nw-2281497689.jpg",
        supportedGenders: {Gender.female},
      ),
      _GenderDependentValue(
        "https://img.freepik.com/free-vector/smiling-young-man-illustration_1308-174669.jpg",
        supportedGenders: {Gender.male},
      ),
      _GenderDependentValue(
        "https://www.shutterstock.com/image-vector/man-character-face-avatar-glasses-260nw-562077406.jpg",
        supportedGenders: {Gender.male},
      ),
      _GenderDependentValue(
        "https://t3.ftcdn.net/jpg/06/32/27/44/360_F_632274405_xKjzs36sfPOEFqggcPDBL0iNYPed18bI.jpg",
        supportedGenders: {Gender.male},
      ),
      _GenderDependentValue(
        "https://img.freepik.com/free-photo/androgynous-avatar-non-binary-queer-person_23-2151100193.jpg",
        supportedGenders: {Gender.nonBinary},
      ),
      _GenderDependentValue(
        "https://www.shutterstock.com/image-vector/non-binary-person-vector-illustration-260nw-2233016045.jpg",
        supportedGenders: {Gender.nonBinary},
      ),
      _GenderDependentValue(
        "https://img.freepik.com/free-photo/androgynous-avatar-non-binary-queer-person_23-2151100221.jpg?t=st=1763088998~exp=1763092598~hmac=935e7fabdc5cbaeac8380ecfe35b53f6973de69385da8704a846ca48e0af3281",
        supportedGenders: {Gender.nonBinary},
      ),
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
    for (var gendersIndex = 0; gendersIndex < genders.length; gendersIndex++) {
      for (var ageRangesIndex = 0; ageRangesIndex < ageRanges.length; ageRangesIndex++) {
        for (var posesIndex = 0; posesIndex < poses.length; posesIndex++) {
          final gender = genders[gendersIndex];
          final ageRange = ageRanges[ageRangesIndex];
          final pose = poses[posesIndex];

          if (excludingCombination.matches(gender: gender, ageRange: ageRange, pose: pose) == false) {
            final name = names.randomValueForGender(gender, _random);
            final imagePath = imagePaths.randomValueForGender(gender, _random);
            final combination = _RandomPropertiesCombination(
              gender: gender,
              ageRange: ageRange,
              pose: pose,
              name: name,
              imagePath: imagePath,
            );
            possibleCombinations.add(combination);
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

    /// 4. Shuffle avatars
    avatars.shuffle();

    /// 5. Return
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

class _GenderDependentValue {
  final String value;
  final Set<Gender> supportedGenders;

  const _GenderDependentValue(this.value, {required this.supportedGenders});
}

extension _RandomItemInList on List<_GenderDependentValue> {
  String randomValueForGender(Gender gender, Random random) {
    final appropriateItems = where((item) => item.supportedGenders.contains(gender)).toList();
    final index = random.nextInt(appropriateItems.length);
    return appropriateItems[index].value;
  }
}
