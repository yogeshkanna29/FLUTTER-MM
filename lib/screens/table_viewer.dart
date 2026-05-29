import 'package:flutter/material.dart';
import 'package:table_viewer/services/api_service.dart';
import 'package:table_viewer/widget/dropdown_with_search.dart';
import 'package:table_viewer/widget/search_field.dart';

// ignore: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:html' as html;
import 'package:excel/excel.dart' hide Border;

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
  void initState() {
    fetchTables();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Database Viewer'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Refresh Tables & Export Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: fetchTables,
                  icon: const Icon(Icons.refresh, color: Colors.greenAccent),
                  label: const Text('Refresh'),
                ),

                ElevatedButton.icon(
                  onPressed: showExportOptions,
                  icon: const Icon(Icons.download, color: Colors.greenAccent),
                  label: const Text('Export'),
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
            if (tableData.isEmpty)
              Expanded(child: _imageNotFound())
            else
              Flexible(
                child: Scrollbar(
                  thumbVisibility: true,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: _buildDataTable(),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  DataTable _buildDataTable() {
    return DataTable(
      border: TableBorder.all(color: Colors.greenAccent),
      checkboxHorizontalMargin: 12,
      clipBehavior: Clip.hardEdge,
      sortColumnIndex: sortColumn != null ? columns.indexOf(sortColumn!) : null,
      sortAscending: isAscending,
      columns: columns.map((col) {
        return DataColumn(
          label: Text(col),
          onSort: (index, ascending) {
            sortData(col, ascending);
          },
        );
      }).toList(),
      columnSpacing: 150,
      dataRowColor:
          WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
            WidgetState.focused: Colors.greenAccent,
            WidgetState.pressed | WidgetState.hovered: Colors.blue,
            WidgetState.hovered: Colors.blueAccent,
            WidgetState.any: Colors.white,
          }),
      dataRowMaxHeight: 50,
      dataTextStyle: const TextStyle(fontSize: 14, color: Colors.black87),
      dividerThickness: 1,
      headingRowColor: WidgetStateProperty.all(Colors.green),
      headingTextStyle: const TextStyle(
        fontSize: 16,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      horizontalMargin: 12,
      showBottomBorder: true,
      showCheckboxColumn: true,
      rows: filteredData.map((row) {
        return DataRow(
          cells: columns.map((col) {
            return DataCell(Column(
              children: [
                Text(formatCellValue(row[col])),
              ],
            ));
          }).toList(),
        );
      }).toList(),
    );
  }

  void showExportOptions() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text("Download CSV"),
              onTap: () {
                Navigator.pop(context);
                exportToCSVWeb();
              },
            ),
            ListTile(
              title: const Text("Download Excel"),
              onTap: () {
                Navigator.pop(context);
                exportToExcelWeb();
              },
            ),
          ],
        );
      },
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

  Future<void> exportToCSVWeb() async {
    if (tableData.isEmpty) return;

    List<List<dynamic>> rows = [];

    // Header
    rows.add(columns);

    // Data
    for (var row in tableData) {
      rows.add(columns.map((col) => formatCellValue(row[col])).toList());
    }

    String csvData = rows.map((e) => e.join(",")).join("\n");

    final blob = html.Blob([csvData]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download", "${selectedTable ?? 'data'}.csv")
      ..click();

    html.Url.revokeObjectUrl(url);
  }

  Future<void> exportToExcelWeb() async {
    if (tableData.isEmpty) return;

    var excel = Excel.createExcel();
    Sheet sheet = excel['Sheet1'];

    // Header
    for (int i = 0; i < columns.length; i++) {
      sheet
              .cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0))
              .value =
          columns[i];
    }

    // Data
    for (int rowIndex = 0; rowIndex < tableData.length; rowIndex++) {
      final row = tableData[rowIndex];

      for (int colIndex = 0; colIndex < columns.length; colIndex++) {
        sheet
            .cell(
              CellIndex.indexByColumnRow(
                columnIndex: colIndex,
                rowIndex: rowIndex + 1,
              ),
            )
            .value = formatCellValue(
          row[columns[colIndex]],
        );
      }
    }

    final bytes = excel.encode();

    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);

    final anchor = html.AnchorElement(href: url)
      ..setAttribute("download", "${selectedTable ?? 'data'}.xlsx")
      ..click();

    html.Url.revokeObjectUrl(url);
  }
}
