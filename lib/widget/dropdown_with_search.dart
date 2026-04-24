import 'package:flutter/material.dart';
import 'package:dropdown_search/dropdown_search.dart';

class TableDropdown extends StatelessWidget {
  final List<String> items;
  final String? selectedItem;
  final Function(String?) onChanged;

  const TableDropdown({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<String>(
      items: items,
      selectedItem: selectedItem,
      popupProps: const PopupProps.menu(showSearchBox: true),
      dropdownDecoratorProps: const DropDownDecoratorProps(
        dropdownSearchDecoration: InputDecoration(
          labelText: "Select Table",
          border: OutlineInputBorder(),
        ),
      ),
      onChanged: onChanged,
    );
  }
}
