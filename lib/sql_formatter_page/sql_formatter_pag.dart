// import 'package:flutter/material.dart';
//
// class SqlFormatterPage extends StatefulWidget {
//   const SqlFormatterPage({super.key});
//
//   @override
//   State<SqlFormatterPage> createState() =>
//       _SqlFormatterPageState();
// }
//
// class _SqlFormatterPageState
//     extends State<SqlFormatterPage> {
//   final controller = TextEditingController();
//
//   String result = "";
//
//   void formatSql() {
//     result = controller.text
//         .replaceAll("SELECT", "\nSELECT")
//         .replaceAll("FROM", "\nFROM")
//         .replaceAll("WHERE", "\nWHERE")
//         .replaceAll("INNER JOIN", "\nINNER JOIN")
//         .replaceAll("LEFT JOIN", "\nLEFT JOIN")
//         .replaceAll("GROUP BY", "\nGROUP BY")
//         .replaceAll("ORDER BY", "\nORDER BY");
//
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: controller,
//               expands: true,
//               maxLines: null,
//               decoration: const InputDecoration(
//                 labelText: "SQL",
//               ),
//             ),
//           ),
//           const SizedBox(height: 10),
//           ElevatedButton(
//             onPressed: formatSql,
//             child: const Text("Format"),
//           ),
//           const SizedBox(height: 10),
//           Expanded(
//             child: SingleChildScrollView(
//               child: SelectableText(result),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

class SqlFormatterPage extends StatefulWidget {
  const SqlFormatterPage({super.key});

  @override
  State<SqlFormatterPage> createState() => _SqlFormatterPageState();
}

class _SqlFormatterPageState extends State<SqlFormatterPage> {
  final TextEditingController controller = TextEditingController();

  String result = "";
  bool isFormatted = false;
  void formatSql() {
    final raw = controller.text.trim();

    if (raw.isEmpty) {
      setState(() {
        result = "No SQL provided";
      });
      return;
    }

    String sql = raw;

    // 1. Normalize spaces
    sql = sql.replaceAll(RegExp(r'\s+'), ' ').trim();

    // 2. Extract semicolon safely
    bool hasSemicolon = sql.endsWith(';');
    if (hasSemicolon) {
      sql = sql.substring(0, sql.length - 1);
    }

    // 3. Handle VALUES formatting properly
    if (sql.toUpperCase().contains("VALUES")) {
      final parts = sql.split(RegExp(r'VALUES', caseSensitive: false));

      String before = parts[0].trim();
      String after = parts.length > 1 ? parts[1].trim() : "";

      // Format multi rows properly
      after = after
          .replaceAll(RegExp(r'\)\s*,\s*\('), '),\n  (')
          .replaceAll(RegExp(r'^\('), '(')
          .trim();

      sql = "$before\nVALUES\n  $after";
    }

    // 4. Add line breaks for main keywords
    final keywords = [
      "SELECT",
      "FROM",
      "WHERE",
      "INSERT INTO",
      "UPDATE",
      "DELETE",
      "GROUP BY",
      "ORDER BY",
    ];

    for (final k in keywords) {
      sql = sql.replaceAll(
        RegExp(r'\b$k\b', caseSensitive: false),
        "\n$k",
      );
    }

    // 5. Clean lines
    List<String> lines = sql
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    // 6. Rebuild nicely
    String formatted = "";

    for (int i = 0; i < lines.length; i++) {
      String line = lines[i];

      if (line.toUpperCase() == "VALUES") {
        formatted += "VALUES\n";
      } else if (line.startsWith("(")) {
        formatted += "  $line\n";
      } else {
        formatted += "$line\n";
      }
    }

    // 7. Restore semicolon
    if (hasSemicolon) {
      formatted = formatted.trim() + ";";
    }

    setState(() {
      result = formatted.trim();
    });
  }

  void copyResult() {
    if (result.isEmpty) return;

    Clipboard.setData(ClipboardData(text: result));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("SQL copied")),
    );
  }

  void clearAll() {
    controller.clear();
    setState(() {
      result = "";
      isFormatted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: const CustomAppBarWidget(title: "SQL Formatter"),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// ACTION BAR
            Row(
              children: [
                ElevatedButton(
                  onPressed: formatSql,
                  child: const Text("Format SQL"),
                ),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: clearAll,
                  child: const Text("Clear"),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: copyResult,
                  icon: const Icon(Icons.copy),
                  label: const Text("Copy"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// SPLIT VIEW
            Expanded(
              child: ResizableSplitView(
                left: _buildInputPanel(),
                right: _buildOutputPanel(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// LEFT INPUT
  Widget _buildInputPanel() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.centerLeft,
            child: const Text(
              "SQL Input",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(height: 1),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: controller,
                maxLines: null,
                expands: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Paste SQL here...",
                  hintStyle: TextStyle(color: Colors.white38),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// RIGHT OUTPUT
  Widget _buildOutputPanel() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Formatted SQL",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (result.isNotEmpty)
                  IconButton(
                    onPressed: copyResult,
                    icon: const Icon(
                      Icons.copy,
                      color: Colors.white70,
                    ),
                  ),
              ],
            ),
          ),

          const Divider(height: 1),

          Expanded(
            child: result.isEmpty
                ? const Center(
              child: Text(
                "Click Format to see result",
                style: TextStyle(color: Colors.white54),
              ),
            )
                : SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: SelectableText(
                result,
                style: const TextStyle(
                  color: Colors.greenAccent,
                  fontFamily: 'monospace',
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}