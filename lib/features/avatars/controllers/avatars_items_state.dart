import '../../../domain/avatars/models/avatar.dart';
import '../../../domain/core/failure.dart';

sealed class AvatarsItemsState {
  const AvatarsItemsState();
}

class AvatarsItemsLoadingState extends AvatarsItemsState {
  const AvatarsItemsLoadingState();
}

class AvatarsItemsReadyState extends AvatarsItemsState {
  final List<Avatar> items;
  const AvatarsItemsReadyState(this.items);
}

class AvatarsItemsEmptyState extends AvatarsItemsState {
  const AvatarsItemsEmptyState();
}

class AvatarsItemsErrorState extends AvatarsItemsState {
  final Failure failure;
  const AvatarsItemsErrorState(this.failure);
}
