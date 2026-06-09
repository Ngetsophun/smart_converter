import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smart_converter/utils/text_style.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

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
      error = "";                    // Clear error on success
    } catch (e) {
      // On invalid JSON: still show original input
      formattedJson = input;
      error = "Invalid JSON format"; // Keep error message
    }

    setState(() {});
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
// ================= VS CODE STYLE JSON HIGHLIGHTING =================
  TextSpan buildJson(String json) {
    // More accurate regex for JSON syntax
    final regex = RegExp(
      r'("(?:(?:\\.|[^"\\])*)")|' + // strings (keys and values)
          r'\b(true|false|null)\b|' +   // booleans & null
          r'\b-?\d+(?:\.\d+)?\b|' +     // numbers
          r'[:,{}[\]]',                 // punctuation
      multiLine: true,
    );

    final spans = <TextSpan>[];
    int lastIndex = 0;

    for (final match in regex.allMatches(json)) {
      if (match.start > lastIndex) {
        spans.add(
          TextSpan(
            text: json.substring(lastIndex, match.start),
            style: AppTextStyle().value14(color: const Color(0xFFD4D4D4)),
          ),
        );
      }

      final text = match.group(0)!;
      Color color = const Color(0xFFD4D4D4); // default

      if (text.startsWith('"')) {
        // Check if it's a key (followed by :)
        final isKey = match.end < json.length &&
            json[match.end].trim() == ':';

        color = isKey
            ? const Color(0xFF9CDCFE)     // Light blue - Keys (like VS Code)
            : const Color(0xFFCE9178);     // Orange - String values
      }
      else if (text == "true" || text == "false") {
        color = const Color(0xFF569CD6);   // Blue
      }
      else if (text == "null") {
        color = const Color(0xFF9B9B9B);   // Gray
      }
      else if (RegExp(r'^-?\d').hasMatch(text)) {
        color = const Color(0xFFB5CEA8);   // Green
      }
      else if (",:{}[]".contains(text)) {
        color = const Color(0xFFD4D4D4);   // Light gray for punctuation
      }

      // Search highlight
      final isMatch = searchText.isNotEmpty &&
          text.toLowerCase().contains(searchText.toLowerCase());

      spans.add(
        TextSpan(
          text: text,
          style: AppTextStyle().value14(
            color: color,
            backgroundColor: isMatch
                ? Colors.greenAccent.withOpacity(0.3)
                : null,
          ),
        ),
      );

      lastIndex = match.end;
    }

    // Remaining text
    if (lastIndex < json.length) {
      spans.add(
        TextSpan(
          text: json.substring(lastIndex),
          style: AppTextStyle().value14(color: const Color(0xFFD4D4D4)),
        ),
      );
    }

    return TextSpan(children: spans);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: CustomAppBarWidget(
        title: "JSON Formatter",

      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ResizableSplitView(
          left: _buildInputPanel(),
          right: _buildOutputPanel(),
        ),
      ),
    );
  }
  Widget _buildInputPanel() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF111827),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          bottomLeft: Radius.circular(10),
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                const Text(
                  "JSON Input",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: clearAll,
                  icon: const Icon(
                    Icons.clear,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: _controller,
                expands: true,
                maxLines: null,
                style: AppTextStyle().value14(color: Colors.white),
                onChanged: autoFormat,
                decoration:  InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Paste JSON here...',
                  hintStyle: AppTextStyle().value14(color: Colors.white54),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }Widget _buildOutputPanel() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF111827),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Text(
                  "Formatted JSON",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),

                SizedBox(
                  width: 250,
                  height: 36,
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        searchText = value;
                      });
                    },
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: "Search...",
                      hintStyle: const TextStyle(color: Colors.white38),
                      prefixIcon: const Icon(Icons.search, size: 18),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                IconButton(
                  onPressed: copyToClipboard,
                  icon: const Icon(Icons.copy, color: Colors.white70),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          if (error.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Colors.red.withOpacity(.15),
              child: Text(
                error,
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SingleChildScrollView(
                child: formattedJson.isEmpty
                    ? Text(
                  "Formatted JSON will appear here...",
                  style: AppTextStyle().value14(color: Colors.white54),
                )
                    : SelectableText.rich(
                  buildJson(formattedJson),
                  style: AppTextStyle().value14(color: Colors.white),
                  selectionControls: materialTextSelectionControls, // Better selection UX
                  onSelectionChanged: (selection, cause) {
                    // Optional: You can add custom behavior here later
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildOutputPanel() {
  //   return Container(
  //     decoration: const BoxDecoration(
  //       color: Color(0xFF111827),
  //       borderRadius: BorderRadius.only(
  //         topRight: Radius.circular(10),
  //         bottomRight: Radius.circular(10),
  //       ),
  //     ),
  //     child: Column(
  //       children: [
  //         Container(
  //           height: 50,
  //           padding: const EdgeInsets.symmetric(
  //             horizontal: 16,
  //           ),
  //           child: Row(
  //             children: [
  //               const Text(
  //                 "Formatted JSON",
  //                 style: TextStyle(
  //                   color: Colors.white,
  //                   fontWeight: FontWeight.bold,
  //                 ),
  //               ),
  //               const Spacer(),
  //
  //               SizedBox(
  //                 width: 250,
  //                 height: 36,
  //                 child: TextField(
  //                   controller: _searchController,
  //                   onChanged: (value) {
  //                     setState(() {
  //                       searchText = value;
  //                     });
  //                   },
  //                   style: const TextStyle(
  //                     color: Colors.white,
  //                     fontSize: 13,
  //                   ),
  //                   decoration: InputDecoration(
  //                     hintText: "Search...",
  //                     hintStyle: const TextStyle(
  //                       color: Colors.white38,
  //                     ),
  //                     prefixIcon: const Icon(
  //                       Icons.search,
  //                       size: 18,
  //                     ),
  //                     border: OutlineInputBorder(
  //                       borderRadius:
  //                       BorderRadius.circular(8),
  //                     ),
  //                     contentPadding:
  //                     EdgeInsets.zero,
  //                   ),
  //                 ),
  //               ),
  //
  //               const SizedBox(width: 10),
  //
  //               IconButton(
  //                 onPressed: copyToClipboard,
  //                 icon: const Icon(
  //                   Icons.copy,
  //                   color: Colors.white70,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //
  //         const Divider(height: 1),
  //
  //         if (error.isNotEmpty)
  //           Container(
  //             width: double.infinity,
  //             padding: const EdgeInsets.all(12),
  //             color: Colors.red.withOpacity(.15),
  //             child: Text(
  //               error,
  //               style: const TextStyle(
  //                 color: Colors.redAccent,
  //               ),
  //             ),
  //           ),
  //
  //         Expanded(
  //           child: Padding(
  //             padding: const EdgeInsets.all(12),
  //             child: SingleChildScrollView(
  //               child: formattedJson.isEmpty
  //                   ?  Text(
  //                 "Formatted JSON will appear here...",
  //                 style: AppTextStyle().value14(color: Colors.white54),
  //               )
  //                   : RichText(
  //                 text: buildJson(
  //                   formattedJson,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}