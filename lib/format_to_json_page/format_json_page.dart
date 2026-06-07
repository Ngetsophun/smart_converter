import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FormatJsonPage extends StatefulWidget {
  const FormatJsonPage({super.key});

  @override
  State<FormatJsonPage> createState() => _FormatJsonPageState();
}

class _FormatJsonPageState extends State<FormatJsonPage> {
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _searchController = TextEditingController();

  String formattedJson = "";
  String error = "";
  String searchText = "";

  // ================= AUTO FORMAT ON PASTE / TYPE =================
  void autoFormat(String input) {
    if (input.trim().isEmpty) {
      setState(() {
        formattedJson = "";
        error = "";
      });
      return;
    }

    try {
      final decoded = jsonDecode(input);
      const encoder = JsonEncoder.withIndent("  ");
      formattedJson = encoder.convert(decoded);

      setState(() {
        error = "";
      });
    } catch (e) {
      setState(() {
        error = "Invalid JSON format";
      });
    }
  }

  void copyToClipboard() {
    if (formattedJson.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: formattedJson));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Copied")),
      );
    }
  }

  void clearAll() {
    setState(() {
      _controller.clear();
      formattedJson = "";
      error = "";
      searchText = "";
      _searchController.clear();
    });
  }

  // ================= VS CODE STYLE + SEARCH HIGHLIGHT =================
  TextSpan buildJson(String json) {
    final regex = RegExp(
      r'("(?:\\.|[^"\\])*")|\\b(true|false|null)\\b|\\b-?\\d+(?:\\.\\d+)?\\b',
    );

    final spans = <TextSpan>[];
    int lastIndex = 0;

    for (final match in regex.allMatches(json)) {
      if (match.start > lastIndex) {
        spans.add(
          TextSpan(
            text: json.substring(lastIndex, match.start),
            style: const TextStyle(color: Color(0xFFD4D4D4)),
          ),
        );
      }

      final text = match.group(0)!;

      Color color;

      if (text.startsWith('"')) {
        color = const Color(0xFFCE9178); // string
      } else if (text == "true" || text == "false") {
        color = const Color(0xFF569CD6);
      } else if (text == "null") {
        color = const Color(0xFF808080);
      } else {
        color = const Color(0xFFB5CEA8);
      }

      // SEARCH HIGHLIGHT
      final isMatch = searchText.isNotEmpty &&
          text.toLowerCase().contains(searchText.toLowerCase());

      spans.add(
        TextSpan(
          text: text,
          style: TextStyle(
            color: color,
            backgroundColor:
            isMatch ? Colors.yellow.withOpacity(0.3) : null,
          ),
        ),
      );

      lastIndex = match.end;
    }

    if (lastIndex < json.length) {
      spans.add(
        TextSpan(
          text: json.substring(lastIndex),
          style: const TextStyle(color: Color(0xFFD4D4D4)),
        ),
      );
    }

    return TextSpan(children: spans);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),

      appBar: AppBar(
        backgroundColor: const Color(0xFF252526),
        title: const Text("JSON Formatter"),
        actions: [
          IconButton(onPressed: clearAll, icon: const Icon(Icons.clear)),
          IconButton(onPressed: copyToClipboard, icon: const Icon(Icons.copy)),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // ================= SEARCH BAR =================
            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Search in JSON...",
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF252526),
                prefixIcon: const Icon(Icons.search, color: Colors.white38),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // ================= INPUT (AUTO FORMAT) =================
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF252526),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _controller,
                  maxLines: null,
                  expands: true,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: "monospace",
                  ),
                  onChanged: (value) {
                    autoFormat(value); // 🔥 AUTO FORMAT HERE
                  },
                  decoration: const InputDecoration(
                    hintText: "Paste JSON here...",
                    hintStyle: TextStyle(color: Colors.white38),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            if (error.isNotEmpty)
              Text(error, style: const TextStyle(color: Colors.red)),

            const SizedBox(height: 10),

            // ================= OUTPUT =================
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white10),
                ),
                child: SingleChildScrollView(
                  child: formattedJson.isEmpty
                      ? const Text(
                    "Formatted JSON will appear here...",
                    style: TextStyle(color: Colors.white38),
                  )
                      : RichText(
                    text: buildJson(formattedJson),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}