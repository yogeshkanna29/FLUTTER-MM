import 'package:flutter/material.dart';
import 'package:table_viewer/services/api_service.dart';
import 'package:table_viewer/widget/dropdown_with_search.dart';
import 'package:table_viewer/widget/search_field.dart';

class TableViewer extends StatefulWidget {
  const TableViewer({super.key});

  @override
  State<TableViewer> createState() => _TableViewerState();
}

class _TableViewerState extends State<TableViewer> {
  List<String> tables = [];
  List<Map<String, dynamic>> tableData = [];
  List<String> columns = [];

  bool isLoading = false;
  String? selectedTable;

  String searchQuery = "";
  String? sortColumn;
  bool isAscending = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Database Viewer'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Refresh Tables & Download Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: fetchTables,
                  icon: const Icon(Icons.refresh, color: Colors.blue),
                  label: const Text('Refresh'),
                ),

                ElevatedButton.icon(
                  onPressed: () => {},
                  icon: const Icon(Icons.download, color: Colors.blue),
                  label: const Text('Download'),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Loader
            if (isLoading) const CircularProgressIndicator(),

            // Dropdown
            if (!isLoading && tables.isNotEmpty)
              // Search
              SearchField(
                hint: "Search",
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),

            const SizedBox(height: 10),

            // Dropdown
            TableDropdown(
              items: tables,
              selectedItem: selectedTable,
              onChanged: onTableSelected,
            ),

            const SizedBox(height: 10),

            // Data Table
            Expanded(
              child: tableData.isEmpty
                  ? _imageNotFound()
                  : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: DataTable(
                          sortColumnIndex: sortColumn != null
                              ? columns.indexOf(sortColumn!)
                              : null,
                          sortAscending: isAscending,
                          columns: columns.map((col) {
                            return DataColumn(
                              label: Text(col),
                              onSort: (index, ascending) {
                                sortData(col, ascending);
                              },
                            );
                          }).toList(),
                          rows: filteredData.map((row) {
                            return DataRow(
                              cells: columns.map((col) {
                                return DataCell(
                                  Text(formatCellValue(row[col])),
                                );
                              }).toList(),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Center _imageNotFound() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(image: AssetImage('../assets/images/cat.png'), height: 150),
          SizedBox(height: 12),
          Text("No Data Found", style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  // Fetch tables
  Future<void> fetchTables() async {
    setState(() {
      isLoading = true;
      tableData = [];
      selectedTable = null;
    });

    final result = await ApiService.getAllTableNames();

    setState(() {
      if (result?['success'] == true) {
        tables = List<String>.from(result?['data'] ?? []);
      }
      isLoading = false;
    });
  }

  // Table selected
  Future<void> onTableSelected(String? value) async {
    if (value == null) return;

    setState(() {
      searchQuery = "";
      sortColumn = null;
      isAscending = true;
      selectedTable = value;
      isLoading = true;
    });

    final result = await ApiService.getTableDatas(value);

    if (result?['success'] == true) {
      final List data = result?['data'] ?? [];

      if (data.isNotEmpty) {
        tableData = List<Map<String, dynamic>>.from(data);
        columns = tableData.first.keys.toList();
      } else {
        tableData = [];
        columns = [];
      }
    }

    setState(() {
      isLoading = false;
    });
  }

  // Filter
  List<Map<String, dynamic>> get filteredData {
    if (searchQuery.isEmpty) return tableData;

    return tableData.where((row) {
      return row.values.any(
        (value) =>
            value.toString().toLowerCase().contains(searchQuery.toLowerCase()),
      );
    }).toList();
  }

  // Sort
  void sortData(String column, bool ascending) {
    setState(() {
      sortColumn = column;
      isAscending = ascending;

      tableData.sort((a, b) {
        final aVal = a[column]?.toString() ?? '';
        final bVal = b[column]?.toString() ?? '';

        return ascending ? aVal.compareTo(bVal) : bVal.compareTo(aVal);
      });
    });
  }

  // Handle nested JSON
  String formatCellValue(dynamic value) {
    if (value == null) return "";

    if (value is Map || value is List) {
      return value.toString();
    }

    return value.toString();
  }
}
