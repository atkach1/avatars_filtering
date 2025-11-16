import 'avatars_items_state.dart';
import '../../../application/avatars/querying/avatars_query_selection.dart';

class AvatarsState {
  final AvatarsQuerySelection querySelection;
  final AvatarsItemsState itemsState;

  /// This property defines if controller did receive new query but it is in debounce logic now
  /// (just to show activity indicator at the top of the screen to show to the user "we are doing what you want"
  /// (but the app is not doing this yet really)
  final bool isWaitingToApplyNewQuery;

  const AvatarsState({required this.querySelection, required this.itemsState, required this.isWaitingToApplyNewQuery});

  AvatarsState copyWith({AvatarsQuerySelection? querySelection, AvatarsItemsState? itemsState}) {
    return AvatarsState(
      querySelection: querySelection ?? this.querySelection,
      itemsState: itemsState ?? this.itemsState,
      isWaitingToApplyNewQuery: isWaitingToApplyNewQuery,
    );
  }
}
