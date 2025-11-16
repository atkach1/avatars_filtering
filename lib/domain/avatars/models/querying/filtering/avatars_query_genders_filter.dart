import 'package:equatable/equatable.dart';

import '../../../entities/gender.dart';

class AvatarsQueryGendersFilter extends Equatable {
  final Set<Gender> selected;

  const AvatarsQueryGendersFilter({required this.selected});

  @override
  List<Object?> get props => [selected];
}
