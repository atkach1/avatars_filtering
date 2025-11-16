import 'package:get/get.dart';

import 'avatars_state.dart';
import 'avatars_items_state.dart';
import '../../../application/avatars/querying/avatars_query_selection.dart';
import '../../../domain/avatars/entities/gender.dart';
import '../../../domain/avatars/entities/pose.dart';
import '../../../domain/avatars/models/querying_results/avatars_query_result.dart';
import '../../../domain/avatars/models/querying/avatars_query.dart';
import '../../../domain/avatars/repositories/avatars_repository.dart';
import '../../../domain/avatars/value_objects/age_category.dart';
import '../../../domain/core/result.dart';
import '../../../domain/core/failure.dart';

class AvatarsController extends GetxController {
  final AvatarsQuerySelection _initialQuerySelection;
  final AvatarsRepository _repository;
  final Duration queryingDelay;

  late final AvatarsState _state;

  AvatarsState get state => _state;

  AvatarsController(
    this._initialQuerySelection,
    this._repository, {
    this.queryingDelay = const Duration(milliseconds: 1500),
  }) {
    _state = AvatarsState(
      querySelection: _initialQuerySelection.obs,
      itemsState: Rx<AvatarsItemsState>(const AvatarsItemsInitialState()),
      isWaitingToApplyNewQuery: false.obs,
    );
  }

  @override
  Future<void> onInit() async {
    super.onInit();

    /// 1. Handle query changing (but this does NOT handle already existed value)
    ever<AvatarsQuerySelection>(_state.querySelection, (_) {
      _state.isWaitingToApplyNewQuery.value = true;
    });
    debounce<AvatarsQuerySelection>(_state.querySelection, (query) async {
      _state.isWaitingToApplyNewQuery.value = false;
      await _applyCurrentQueryIfNeeded();
    }, time: queryingDelay);

    /// 2. Call fetch for initial state
    _applyCurrentQueryIfNeeded();
  }

  AvatarsQuerySelection get _currentQuerySelection => _state.querySelection.value;

  //<editor-fold desc="Query applying">
  void applyNewSelectedGendersFilter(Set<Gender> newSelected) {
    final query = _currentQuerySelection;
    final newFilters = query.filters.copyWith(genders: query.filters.genders.copyWith(selected: newSelected));
    _setNewQuery(query.copyWith(filters: newFilters));
  }

  void applyNewSelectedAgeCategoriesFilter(Set<AgeCategory> newSelected) {
    final query = _currentQuerySelection;
    final newFilters = query.filters.copyWith(
      ageCategories: query.filters.ageCategories.copyWith(selected: newSelected),
    );
    _setNewQuery(query.copyWith(filters: newFilters));
  }

  void applyNewSelectedPosesFilter(Set<Pose> newSelected) {
    final query = _currentQuerySelection;
    final newFilters = query.filters.copyWith(poses: query.filters.poses.copyWith(selected: newSelected));
    _setNewQuery(query.copyWith(filters: newFilters));
  }

  void resetFilters() {
    final newQuery = _currentQuerySelection.resetFilters();
    _setNewQuery(newQuery);
  }

  void _setNewQuery(AvatarsQuerySelection newQuerySelection) {
    _state.querySelection.value = newQuerySelection;
  }

  /// This is the real querying
  AvatarsQuery? _lastFetchingQuery;
  Future<void> _applyCurrentQueryIfNeeded() async {
    /// 1. Get current query
    final currentQuery = _currentQuerySelection.toQuery();

    /// 2. Check "if needed" - if the result query (for some states) is the same -> not needed.
    /// (Example: user did change filters several times and the last change was the same filters state as before any changes).
    final currentItemsState = _state.itemsState.value;
    final isNeeded = switch (currentItemsState) {
      AvatarsItemsLoadingState loadingState => loadingState.query != currentQuery,
      AvatarsItemsReadyState readyState => readyState.query != currentQuery,

      /// let's reload items for [initial, empty, error] states - maybe there are some new data available
      AvatarsItemsInitialState _ => true,
      AvatarsItemsEmptyState _ => true,
      AvatarsItemsErrorState _ => true,
    };
    if (isNeeded == false) {
      return;
    }

    /// 3. Save fetching query to last
    _lastFetchingQuery = currentQuery;

    /// 4. Set state to loading
    _state.itemsState.value = AvatarsItemsLoadingState(currentQuery);

    /// 5. Call repo to fetch items
    final requestResult = await _repository.fetch(currentQuery);

    /// 6. Check if query is not changed while fetching (there is no way to stop fetch - let's just do this here for easier).
    final requestQuery = requestResult.request;
    if (_lastFetchingQuery != null) {
      if (_lastFetchingQuery != requestQuery) {
        return;
      }
    }

    /// 7. Handle result
    final result = requestResult.result;
    switch (result) {
      case SuccessResult<AvatarsQueryResult, Failure> _:
        final isEmpty = result.success.items.isEmpty;
        _state.itemsState.value = isEmpty
            ? AvatarsItemsEmptyState(requestQuery)
            : AvatarsItemsReadyState(requestQuery, result.success.items);
      case FailureResult<AvatarsQueryResult, Failure> _:
        _state.itemsState.value = AvatarsItemsErrorState(requestQuery, result.failure.toMessage());
    }
  }

  //</editor-fold>
}
