import '../../../../domain/avatars/entities/gender.dart';
import '../../../../domain/avatars/models/querying/filtering/avatars_query_genders_filter.dart';

class AvatarsQueryGendersFilterSelection implements AvatarsQueryGendersFilter {
  final List<Gender> available;
  @override
  final Set<Gender> selected;

  const AvatarsQueryGendersFilterSelection({required this.available, required this.selected});

  AvatarsQueryGendersFilterSelection copyWith({required Set<Gender> selected}) {
    return AvatarsQueryGendersFilterSelection(available: available, selected: selected);
  }
}
