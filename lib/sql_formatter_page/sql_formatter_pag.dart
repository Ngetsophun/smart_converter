import 'package:flutter/material.dart';

class SqlFormatterPage extends StatefulWidget {
  const SqlFormatterPage({super.key});

  @override
  State<SqlFormatterPage> createState() =>
      _SqlFormatterPageState();
}

class _SqlFormatterPageState
    extends State<SqlFormatterPage> {
  final controller = TextEditingController();

  String result = "";

  void formatSql() {
    result = controller.text
        .replaceAll("SELECT", "\nSELECT")
        .replaceAll("FROM", "\nFROM")
        .replaceAll("WHERE", "\nWHERE")
        .replaceAll("INNER JOIN", "\nINNER JOIN")
        .replaceAll("LEFT JOIN", "\nLEFT JOIN")
        .replaceAll("GROUP BY", "\nGROUP BY")
        .replaceAll("ORDER BY", "\nORDER BY");

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              expands: true,
              maxLines: null,
              decoration: const InputDecoration(
                labelText: "SQL",
              ),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: formatSql,
            child: const Text("Format"),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: SingleChildScrollView(
              child: SelectableText(result),
            ),
          ),
        ],
      ),
    );
  }
}