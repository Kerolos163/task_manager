
import 'package:flutter/material.dart';

class FilterTypeWidget extends StatelessWidget {
  final String? selectedItem;
  final List<String> types;
  final void Function(String) onChanged;
  const FilterTypeWidget({
    super.key,
    required this.types,
    required this.onChanged,
    this.selectedItem,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          ...types.map(
            (e) => Expanded(
              child: GestureDetector(
                onTap: () => onChanged(e),
                child: AnimatedContainer(
                  padding: EdgeInsets.all(8),
                  duration: Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: selectedItem == e
                        ? Theme.of(context).colorScheme.primary
                        : Colors.transparent,
                  ),
                  child: Text(
                    e,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
