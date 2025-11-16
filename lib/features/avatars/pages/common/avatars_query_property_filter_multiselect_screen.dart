import 'package:flutter/material.dart';
import 'package:collection/collection.dart';

sealed class AvatarsQueryPropertyFilterPresentation {
  const AvatarsQueryPropertyFilterPresentation();
}

class AvatarsQueryPropertyFilterPresentationStandard extends AvatarsQueryPropertyFilterPresentation {
  final String title;
  final String? subtitle;

  const AvatarsQueryPropertyFilterPresentationStandard({required this.title, required this.subtitle});
}

class AvatarsQueryPropertyFilterMultiselectScreen<PropertyValue> extends StatefulWidget {
  final String title;
  final List<PropertyValue> available;
  final Set<PropertyValue> selected;

  /// This is property position in the left part of the cell. Without checkbox.
  final AvatarsQueryPropertyFilterPresentation Function(PropertyValue) propertyValuePresentationBuilder;

  /// if selected values are not changes -> return null
  final void Function(Set<PropertyValue>? changedSelected) onFinished;
  final String applyActionTitle;

  const AvatarsQueryPropertyFilterMultiselectScreen({
    super.key,
    required this.title,
    required this.available,
    required this.selected,
    required this.propertyValuePresentationBuilder,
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
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      child: Column(
        children: [
          /// popup title
          Row(
            children: [
              Text(widget.title, style: Theme.of(context).textTheme.headlineLarge),
              Spacer(),
              IconButton(onPressed: _onClose, icon: Icon(Icons.close)),
            ],
          ),
          const SizedBox(height: 12),

          /// options
          for (final item in widget.available)
            Row(
              children: [
                _OptionPayload(item, widget.propertyValuePresentationBuilder),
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
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(onPressed: _onApply, child: Text(widget.applyActionTitle)),
          ),
        ],
      ),
    );
  }

  void _onApply() {
    final setEquality = SetEquality<PropertyValue>();
    final isSelectionChanged = setEquality.equals(widget.selected, _selected) == false;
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

class _OptionPayload<PropertyValue> extends StatelessWidget {
  final PropertyValue value;
  final AvatarsQueryPropertyFilterPresentation Function(PropertyValue) propertyValuePresentationBuilder;

  const _OptionPayload(this.value, this.propertyValuePresentationBuilder);

  @override
  Widget build(BuildContext context) {
    final optionPresentation = propertyValuePresentationBuilder(value);
    switch (optionPresentation) {
      case AvatarsQueryPropertyFilterPresentationStandard _:
        final subtitle = optionPresentation.subtitle;
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                optionPresentation.title,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, height: 1.1, letterSpacing: 0),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, height: 1.4, letterSpacing: 0),
                ),
              ],
            ],
          ),
        );
    }
  }
}
