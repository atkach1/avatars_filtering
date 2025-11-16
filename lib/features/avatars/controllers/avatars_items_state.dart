import '../../../domain/avatars/models/avatar.dart';
import '../../../domain/avatars/models/querying/avatars_query.dart';

sealed class AvatarsItemsState {
  const AvatarsItemsState();
}

class AvatarsItemsInitialState extends AvatarsItemsState {
  const AvatarsItemsInitialState();
}

class AvatarsItemsLoadingState extends AvatarsItemsState {
  final AvatarsQuery query;
  const AvatarsItemsLoadingState(this.query);
}

class AvatarsItemsReadyState extends AvatarsItemsState {
  final AvatarsQuery query;
  final List<Avatar> items;
  const AvatarsItemsReadyState(this.query, this.items);
}

class AvatarsItemsEmptyState extends AvatarsItemsState {
  final AvatarsQuery query;
  const AvatarsItemsEmptyState(this.query);
}

class AvatarsItemsErrorState extends AvatarsItemsState {
  final AvatarsQuery query;
  final String message;
  const AvatarsItemsErrorState(this.query, this.message);
}
