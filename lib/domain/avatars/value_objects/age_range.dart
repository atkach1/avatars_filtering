import 'package:equatable/equatable.dart';

sealed class AgeRange extends Equatable {
  const AgeRange();

  bool contains(int age);
}

class AgeFromToRange extends AgeRange {
  final int from;
  final int to;

  const AgeFromToRange({required this.from, required this.to});

  @override
  bool contains(int age) {
    return from <= age && age <= to;
  }

  @override
  List<Object?> get props => [from, to];
}

class AgeFromRange extends AgeRange {
  final int from;

  const AgeFromRange({required this.from});

  @override
  bool contains(int age) {
    return from <= age;
  }

  @override
  List<Object?> get props => [from];
}

class AgeToRange extends AgeRange {
  final int to;

  const AgeToRange({required this.to});

  @override
  bool contains(int age) {
    return age <= to;
  }

  @override
  List<Object?> get props => [to];
}
