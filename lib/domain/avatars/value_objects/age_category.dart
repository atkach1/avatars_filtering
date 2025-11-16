import 'package:equatable/equatable.dart';

import 'age_range.dart';
import '../entities/age_category_identifier.dart';

class AgeCategory extends Equatable {
  final AgeCategoryIdentifier identifier;
  final AgeRange range;

  const AgeCategory({required this.identifier, required this.range});

  @override
  List<Object?> get props => [identifier, range];
}
