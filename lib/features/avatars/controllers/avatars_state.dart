import 'package:get/get.dart';
import 'avatars_items_state.dart';
import '../../../application/avatars/querying/avatars_query_selection.dart';

class AvatarsState {
  final Rx<AvatarsQuerySelection> querySelection;
  final Rx<AvatarsItemsState> itemsState;

  /// This property defines if controller did receive new query but it is in debounce logic now
  /// (just to show activity indicator at the top of the screen to show to the user "we are doing what you want"
  /// (but the app is not doing this yet really)
  final RxBool isWaitingToApplyNewQuery;

  const AvatarsState({required this.querySelection, required this.itemsState, required this.isWaitingToApplyNewQuery});
}
