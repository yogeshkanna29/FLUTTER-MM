import 'package:birdle/services/user_service.dart';
import 'package:flutter/material.dart';

class EntireDatabasePage extends StatefulWidget {
  const EntireDatabasePage({super.key});

  @override
  State<EntireDatabasePage> createState() => _EntireDatabasePageState();
}

class _EntireDatabasePageState extends State<EntireDatabasePage> {
  Map? allDbData;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Entire Database',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () => fetchEntireDatabase(),
          child: const Text('Fetch Entire Database'),
        ),
        const SizedBox(height: 20),
        if (allDbData != null)
          Expanded(
            child: ListView(
              children: allDbData!.entries.map((entry) {
                final tableName = entry.key;
                final tableData = entry.value;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tableName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    if (tableData is List)
                      ...tableData.map((item) {
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Text(item.toString()),
                          ),
                        );
                      }).toList(),

                    const SizedBox(height: 20),
                  ],
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}

Future<void> fetchEntireDatabase() async {
  try {
    final response = await UserService.getEntireDatabase();
    print('res $response.data');

    if (response != null) {
      setState() {
        allDbData:
        response['data'];
      }
    }
  } catch (e) {
    print('Error fetching entire database: $e');
  }
}
