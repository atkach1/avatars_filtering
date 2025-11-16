import 'package:flutter/material.dart';

class AvatarsQueryPropertyFilterMultiselectScreen<PropertyValue> extends StatefulWidget {
  final String title;
  final List<PropertyValue> available;
  final Set<PropertyValue> selected;

  /// This is property position in the left part of the cell. Without checkbox.
  final Widget Function(PropertyValue) propertyValueWidgetBuilder;

  /// if selected values are not changes -> return null
  final void Function(Set<PropertyValue>? changedSelected) onFinished;
  final String applyActionTitle;

  const AvatarsQueryPropertyFilterMultiselectScreen({
    super.key,
    required this.title,
    required this.available,
    required this.selected,
    required this.propertyValueWidgetBuilder,
    required this.onFinished,
    required this.applyActionTitle,
  });

  @override
  State<AvatarsQueryPropertyFilterMultiselectScreen<PropertyValue>> createState() =>
      _AvatarsQueryPropertyFilterMultiselectScreenState<PropertyValue>();
}

class _AvatarsQueryPropertyFilterMultiselectScreenState<PropertyValue>
    extends State<AvatarsQueryPropertyFilterMultiselectScreen<PropertyValue>> {
  late Set<PropertyValue> _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selected.toSet();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// popup title
        Row(
          children: [
            Text(widget.title),
            Spacer(),
            IconButton(onPressed: _onClose, icon: Icon(Icons.close)),
          ],
        ),

        /// options
        for (final item in widget.available)
          Row(
            children: [
              widget.propertyValueWidgetBuilder(item),
              Spacer(),
              Checkbox(
                value: _selected.contains(item),
                onChanged: (bool? value) {
                  if (value != null) {
                    _toggle(item);
                  }
                },
              ),
            ],
          ),

        /// apply button
        ElevatedButton(onPressed: _onApply, child: Text(widget.applyActionTitle)),
      ],
    );
  }

  void _onApply() {
    final isSelectionChanged = widget.selected != _selected;
    finish(isSelectionChanged ? _selected : null);
  }

  void _onClose() {
    finish(null);
  }

  void finish(Set<PropertyValue>? newSelected) {
    widget.onFinished(newSelected);
  }

  void _toggle(PropertyValue p) {
    setState(() {
      if (_selected.contains(p)) {
        _selected.remove(p);
      } else {
        _selected.add(p);
      }
    });
  }
}
