import 'package:equatable/equatable.dart';

class AvatarId extends Equatable {
  final String value;

  const AvatarId(this.value);

  @override
  List<Object?> get props => [value];
}
