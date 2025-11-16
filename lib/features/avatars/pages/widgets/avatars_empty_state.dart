import 'package:flutter/material.dart';

class AvatarsEmptyState extends StatelessWidget {
  final VoidCallback onResetFilters;

  const AvatarsEmptyState({super.key, required this.onResetFilters});

  @override
  Widget build(BuildContext context) {
    return Text("Nothing found. Add button here.");
  }
}
