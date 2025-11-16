import 'package:flutter/material.dart';

import '../../../../generated/l10n.dart';

class AvatarsEmptyState extends StatelessWidget {
  final VoidCallback onResetFilters;

  const AvatarsEmptyState({super.key, required this.onResetFilters});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Spacer(flex: 1),
        Image.asset("assets/images/avatars/avatars_filters_empty_state/avatars_filters_empty_state.png"),
        Text(
          S.of(context).avatarsEmptyStateMessage,
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        OutlinedButton(onPressed: onResetFilters, child: Text(S.of(context).avatarsEmptyStateResetFiltersActionTitle)),
        Spacer(flex: 2),
      ],
    );
  }
}
