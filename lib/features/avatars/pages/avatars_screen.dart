import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'package:get/get.dart';

import 'avatars_query_age_categories_filter_screen.dart';
import 'avatars_query_genders_filter_screen.dart';
import 'avatars_query_poses_filter_screen.dart';

import 'widgets/avatars_query_bar.dart';
import 'widgets/avatars_sliver_grid.dart';
import 'widgets/avatars_empty_state.dart';

import '../controllers/avatars_controller.dart';
import '../controllers/avatars_items_state.dart';

import '../../../generated/l10n.dart';

class AvatarsScreen extends GetView<AvatarsController> {
  const AvatarsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const sidePadding = 20.0;
    const itemsStateTopPadding = 12.0;
    const loadingIndicatorTopPadding = itemsStateTopPadding * 2;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final screenTitle = S.of(context).avatarsScreenTitle;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          /// app bar
          SliverAppBar(
            pinned: true,
            floating: true,
            expandedHeight: 90,
            elevation: 0,
            scrolledUnderElevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              titlePadding: const EdgeInsets.only(left: sidePadding, bottom: 0),
              title: Text(screenTitle),
              collapseMode: CollapseMode.parallax,
            ),
          ),

          /// query row (it always exists and always available for editing)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: sidePadding),
              child: Obx(
                () => AvatarsQueryBar(
                  querySelection: controller.state.querySelection.value,
                  onFiltersGendersSelection: () => _openFilterGendersBottomSheet(controller),
                  onFiltersAgesSelection: () => _openFilterAgesBottomSheet(controller),
                  onFiltersPosesSelection: () => _openFilterPosesBottomSheet(controller),
                  onFiltersReset: () => controller.resetFilters(),
                ),
              ),
            ),
          ),
          //
          // /// isWaitingToApplyNewQuery activity indicator
          // Obx(() {
          //   final isPreparing = controller.state.isWaitingToApplyNewQuery.value;
          //   return SliverToBoxAdapter(
          //     child: isPreparing
          //         ? Padding(
          //             padding: EdgeInsets.only(left: sidePadding, right: sidePadding, top: loadingIndicatorTopPadding),
          //             child: const Align(alignment: Alignment.topCenter, child: CupertinoActivityIndicator()),
          //           )
          //         : const SizedBox(),
          //   );
          // }),

          /// items state
          Obx(() {
            final state = controller.state.itemsState.value;

            switch (state) {
              case AvatarsItemsInitialState _:
              case AvatarsItemsLoadingState _:
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(left: sidePadding, right: sidePadding, top: loadingIndicatorTopPadding),
                    child: const Align(alignment: Alignment.topCenter, child: CupertinoActivityIndicator()),
                  ),
                );

              case AvatarsItemsEmptyState _:
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: EdgeInsets.only(left: sidePadding * 2, right: sidePadding * 2, top: itemsStateTopPadding),
                    child: Align(
                      alignment: Alignment(0.0, -0.35),
                      child: AvatarsEmptyState(onResetFilters: controller.resetFilters),
                    ),
                  ),
                );

              case AvatarsItemsErrorState _:
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(left: sidePadding, right: sidePadding, top: itemsStateTopPadding),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Text(S.of(context).avatarsErrorStateFailureTemplate(state.message)),
                    ),
                  ),
                );

              case AvatarsItemsReadyState _:
                return AvatarsSliverGrid(
                  items: state.items,
                  padding: EdgeInsets.only(
                    left: sidePadding,
                    right: sidePadding,
                    bottom: bottomPadding,
                    top: itemsStateTopPadding,
                  ),
                );
            }
          }),
        ],
      ),
    );
  }

  //<editor-fold desc="Open bottom sheets (filters)">
  void _openFilterGendersBottomSheet(AvatarsController controller) {
    final genders = controller.state.querySelection.value.filters.genders;
    final widget = AvatarsQueryGendersFilterScreen(
      filtersSelection: genders,
      onFinished: (newSelectedGenders) {
        if (newSelectedGenders != null) {
          controller.applyNewSelectedGendersFilter(newSelectedGenders);
        }
        Get.back();
      },
    );
    _openFiltersBottomSheet(widget);
  }

  void _openFilterAgesBottomSheet(AvatarsController controller) {
    final ageCategories = controller.state.querySelection.value.filters.ageCategories;
    final widget = AvatarsQueryAgeCategoriesFilterScreen(
      filtersSelection: ageCategories,
      onFinished: (newSelectedAgeCategories) {
        if (newSelectedAgeCategories != null) {
          controller.applyNewSelectedAgeCategoriesFilter(newSelectedAgeCategories);
        }
        Get.back();
      },
    );
    _openFiltersBottomSheet(widget);
  }

  void _openFilterPosesBottomSheet(AvatarsController controller) {
    final poses = controller.state.querySelection.value.filters.poses;
    final widget = AvatarsQueryPosesFilterScreen(
      filtersSelection: poses,
      onFinished: (newSelectedPoses) {
        if (newSelectedPoses != null) {
          controller.applyNewSelectedPosesFilter(newSelectedPoses);
        }
        Get.back();
      },
    );
    _openFiltersBottomSheet(widget);
  }

  void _openFiltersBottomSheet(Widget widget) {
    const transparentPadding = 16.0;
    final context = Get.context!;
    final bottomSheetTheme = Theme.of(context).bottomSheetTheme;
    final barrierColor = bottomSheetTheme.modalBarrierColor;

    Get.bottomSheet(
      SafeArea(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 520),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: transparentPadding),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(28)),
                color: bottomSheetTheme.modalBackgroundColor,
              ),
              child: widget,
            ),
          ),
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: barrierColor,
    );
  }

  //</editor-fold>
}
