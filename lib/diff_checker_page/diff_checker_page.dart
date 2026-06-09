// // // // import 'package:flutter/material.dart';
// // // //
// // // // class DiffCheckerPage extends StatefulWidget {
// // // //   const DiffCheckerPage({super.key});
// // // //
// // // //   @override
// // // //   State<DiffCheckerPage> createState() =>
// // // //       _DiffCheckerPageState();
// // // // }
// // // //
// // // // class _DiffCheckerPageState
// // // //     extends State<DiffCheckerPage> {
// // // //   final oldController = TextEditingController();
// // // //   final newController = TextEditingController();
// // // //
// // // //   bool same = false;
// // // //
// // // //   void compare() {
// // // //     same =
// // // //         oldController.text.trim() ==
// // // //             newController.text.trim();
// // // //
// // // //     setState(() {});
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Padding(
// // // //       padding: const EdgeInsets.all(16),
// // // //       child: Column(
// // // //         children: [
// // // //           Expanded(
// // // //             child: TextField(
// // // //               controller: oldController,
// // // //               maxLines: null,
// // // //               expands: true,
// // // //               decoration: const InputDecoration(
// // // //                 labelText: "Old Text",
// // // //               ),
// // // //             ),
// // // //           ),
// // // //
// // // //           const SizedBox(height: 10),
// // // //
// // // //           Expanded(
// // // //             child: TextField(
// // // //               controller: newController,
// // // //               maxLines: null,
// // // //               expands: true,
// // // //               decoration: const InputDecoration(
// // // //                 labelText: "New Text",
// // // //               ),
// // // //             ),
// // // //           ),
// // // //
// // // //           const SizedBox(height: 10),
// // // //
// // // //           ElevatedButton(
// // // //             onPressed: compare,
// // // //             child: const Text("Compare"),
// // // //           ),
// // // //
// // // //           const SizedBox(height: 10),
// // // //
// // // //           Text(
// // // //             same
// // // //                 ? "Identical ✅"
// // // //                 : "Different ❌",
// // // //             style: const TextStyle(
// // // //               fontSize: 18,
// // // //             ),
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // //
// // // import 'package:flutter/material.dart';
// // //
// // // import '../home_page/widget/resizable_split_view.dart';
// // // import '../widget/custom_app_bar_widget.dart';
// // //
// // // class DiffCheckerPage extends StatefulWidget {
// // //   const DiffCheckerPage({super.key});
// // //
// // //   @override
// // //   State<DiffCheckerPage> createState() => _DiffCheckerPageState();
// // // }
// // //
// // // class _DiffCheckerPageState extends State<DiffCheckerPage> {
// // //   final oldController = TextEditingController();
// // //   final newController = TextEditingController();
// // //
// // //   bool? same;
// // //
// // //   void compare() {
// // //     setState(() {
// // //       same = oldController.text.trim() ==
// // //           newController.text.trim();
// // //     });
// // //   }
// // //
// // //   void clear() {
// // //     setState(() {
// // //       oldController.clear();
// // //       newController.clear();
// // //       same = null;
// // //     });
// // //   }
// // //
// // //   Widget buildButton(String text, VoidCallback onTap) {
// // //     return Expanded(
// // //       child: ElevatedButton(
// // //         onPressed: onTap,
// // //         style: ElevatedButton.styleFrom(
// // //           backgroundColor: const Color(0xFF1F2937),
// // //           foregroundColor: Colors.white,
// // //           shape: RoundedRectangleBorder(
// // //             borderRadius: BorderRadius.circular(10),
// // //           ),
// // //         ),
// // //         child: Text(text),
// // //       ),
// // //     );
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: const Color(0xFF0B1220),
// // //       appBar: const CustomAppBarWidget(title: "Diff Checker"),
// // //
// // //       body: Padding(
// // //         padding: const EdgeInsets.all(20),
// // //         child: Column(
// // //           children: [
// // //             /// ACTION BAR
// // //             Row(
// // //               children: [
// // //                 buildButton("Compare", compare),
// // //                 const SizedBox(width: 10),
// // //                 buildButton("Clear", clear),
// // //               ],
// // //             ),
// // //
// // //             const SizedBox(height: 20),
// // //
// // //             /// SPLIT VIEW
// // //             Expanded(
// // //               child: ResizableSplitView(
// // //                 left: _buildLeft(),
// // //                 right: _buildRight(),
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }
// // //
// // //   /// LEFT PANEL (Old Text)
// // //   Widget _buildLeft() {
// // //     return Container(
// // //       decoration: BoxDecoration(
// // //         color: const Color(0xFF111827),
// // //         borderRadius: BorderRadius.circular(16),
// // //       ),
// // //       child: Column(
// // //         children: [
// // //           Container(
// // //             height: 50,
// // //             padding: const EdgeInsets.symmetric(horizontal: 16),
// // //             alignment: Alignment.centerLeft,
// // //             child: const Text(
// // //               "Old Text",
// // //               style: TextStyle(
// // //                 color: Colors.white,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),
// // //           ),
// // //           const Divider(height: 1),
// // //
// // //           Expanded(
// // //             child: Padding(
// // //               padding: const EdgeInsets.all(16),
// // //               child: TextField(
// // //                 controller: oldController,
// // //                 maxLines: null,
// // //                 expands: true,
// // //                 style: const TextStyle(color: Colors.white),
// // //                 decoration: const InputDecoration(
// // //                   border: InputBorder.none,
// // //                   hintText: "Paste old text...",
// // //                   hintStyle: TextStyle(color: Colors.white38),
// // //                 ),
// // //               ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // //
// // //   /// RIGHT PANEL (New Text + Result)
// // //   Widget _buildRight() {
// // //     return Container(
// // //       decoration: BoxDecoration(
// // //         color: const Color(0xFF111827),
// // //         borderRadius: BorderRadius.circular(16),
// // //       ),
// // //       child: Column(
// // //         children: [
// // //           Container(
// // //             height: 50,
// // //             padding: const EdgeInsets.symmetric(horizontal: 16),
// // //             alignment: Alignment.centerLeft,
// // //             child: const Text(
// // //               "New Text",
// // //               style: TextStyle(
// // //                 color: Colors.white,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),
// // //           ),
// // //           const Divider(height: 1),
// // //
// // //           Expanded(
// // //             child: Padding(
// // //               padding: const EdgeInsets.all(16),
// // //               child: TextField(
// // //                 controller: newController,
// // //                 maxLines: null,
// // //                 expands: true,
// // //                 style: const TextStyle(color: Colors.white),
// // //                 decoration: const InputDecoration(
// // //                   border: InputBorder.none,
// // //                   hintText: "Paste new text...",
// // //                   hintStyle: TextStyle(color: Colors.white38),
// // //                 ),
// // //               ),
// // //             ),
// // //           ),
// // //
// // //           const Divider(height: 1),
// // //
// // //           /// RESULT PANEL
// // //           Container(
// // //             height: 80,
// // //             width: double.infinity,
// // //             padding: const EdgeInsets.all(16),
// // //             decoration: const BoxDecoration(
// // //               color: Color(0xFF0F172A),
// // //             ),
// // //             child: Center(
// // //               child: Text(
// // //                 same == null
// // //                     ? "Click Compare"
// // //                     : same == true
// // //                     ? "Identical ✅"
// // //                     : "Different ❌",
// // //                 style: TextStyle(
// // //                   fontSize: 18,
// // //                   fontWeight: FontWeight.bold,
// // //                   color: same == null
// // //                       ? Colors.white54
// // //                       : same == true
// // //                       ? Colors.greenAccent
// // //                       : Colors.redAccent,
// // //                 ),
// // //               ),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'dart:convert';
// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// //
// // import '../home_page/widget/resizable_split_view.dart';
// // import '../widget/custom_app_bar_widget.dart';
// //
// // class DiffCheckerPage extends StatefulWidget {
// //   const DiffCheckerPage({super.key});
// //
// //   @override
// //   State<DiffCheckerPage> createState() => _DiffCheckerPageState();
// // }
// //
// // class _DiffCheckerPageState extends State<DiffCheckerPage> {
// //   final oldController = TextEditingController();
// //   final newController = TextEditingController();
// //
// //   bool ignoreWhitespace = true;
// //
// //   List<String> oldLines = [];
// //   List<String> newLines = [];
// //
// //   String diffReport = "";
// //
// //   /// ----------------------------
// //   /// NORMALIZE TEXT
// //   /// ----------------------------
// //   String normalize(String text) {
// //     if (ignoreWhitespace) {
// //       return text.trim().replaceAll(RegExp(r'\s+'), ' ');
// //     }
// //     return text;
// //   }
// //
// //   /// ----------------------------
// //   /// COMPARE LINES
// //   /// ----------------------------
// //   void compare() {
// //     final oldText = normalize(oldController.text);
// //     final newText = normalize(newController.text);
// //
// //     oldLines = oldText.split('\n');
// //     newLines = newText.split('\n');
// //
// //     final buffer = StringBuffer();
// //
// //     buffer.writeln("===== DIFF REPORT =====\n");
// //
// //     final max = oldLines.length > newLines.length
// //         ? oldLines.length
// //         : newLines.length;
// //
// //     for (int i = 0; i < max; i++) {
// //       final oldLine = i < oldLines.length ? oldLines[i] : "";
// //       final newLine = i < newLines.length ? newLines[i] : "";
// //
// //       if (oldLine == newLine) {
// //         buffer.writeln("  $oldLine");
// //       } else {
// //         buffer.writeln("- $oldLine");
// //         buffer.writeln("+ $newLine");
// //       }
// //     }
// //
// //     diffReport = buffer.toString();
// //
// //     setState(() {});
// //   }
// //
// //   /// ----------------------------
// //   /// WORD DIFF (SIMPLE)
// //   /// ----------------------------
// //   List<TextSpan> buildWordDiff(String a, String b) {
// //     final aWords = a.split(' ');
// //     final bWords = b.split(' ');
// //
// //     final spans = <TextSpan>[];
// //
// //     final max = aWords.length > bWords.length
// //         ? aWords.length
// //         : bWords.length;
// //
// //     for (int i = 0; i < max; i++) {
// //       final aw = i < aWords.length ? aWords[i] : "";
// //       final bw = i < bWords.length ? bWords[i] : "";
// //
// //       if (aw == bw) {
// //         spans.add(TextSpan(
// //           text: "$aw ",
// //           style: const TextStyle(color: Colors.white),
// //         ));
// //       } else {
// //         if (aw.isNotEmpty) {
// //           spans.add(TextSpan(
// //             text: "$aw ",
// //             style: const TextStyle(color: Colors.redAccent),
// //           ));
// //         }
// //         if (bw.isNotEmpty) {
// //           spans.add(TextSpan(
// //             text: "$bw ",
// //             style: const TextStyle(color: Colors.greenAccent),
// //           ));
// //         }
// //       }
// //     }
// //
// //     return spans;
// //   }
// //
// //   /// ----------------------------
// //   /// JSON DIFF (TREE STYLE)
// //   /// ----------------------------
// //   Widget buildJsonDiff() {
// //     try {
// //       final oldJson = jsonDecode(oldController.text);
// //       final newJson = jsonDecode(newController.text);
// //
// //       return SingleChildScrollView(
// //         child: Text(
// //           const JsonEncoder.withIndent("  ").convert({
// //             "old": oldJson,
// //             "new": newJson,
// //           }),
// //           style: const TextStyle(
// //             color: Colors.greenAccent,
// //             fontFamily: 'monospace',
// //           ),
// //         ),
// //       );
// //     } catch (_) {
// //       return const Center(
// //         child: Text(
// //           "Invalid JSON for tree diff",
// //           style: TextStyle(color: Colors.redAccent),
// //         ),
// //       );
// //     }
// //   }
// //
// //   /// ----------------------------
// //   /// EXPORT REPORT
// //   /// ----------------------------
// //   Future<void> exportReport() async {
// //     final text = diffReport.isEmpty ? "No diff yet" : diffReport;
// //
// //     await Clipboard.setData(ClipboardData(text: text));
// //
// //     if (mounted) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text("Diff report copied")),
// //       );
// //     }
// //   }
// //
// //   /// ----------------------------
// //   /// UI BUTTON
// //   /// ----------------------------
// //   Widget btn(String text, VoidCallback onTap) {
// //     return Expanded(
// //       child: ElevatedButton(
// //         onPressed: onTap,
// //         style: ElevatedButton.styleFrom(
// //           backgroundColor: const Color(0xFF1F2937),
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(10),
// //           ),
// //         ),
// //         child: Text(text),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF0B1220),
// //       appBar: const CustomAppBarWidget(title: "Advanced Diff Checker"),
// //
// //       body: Padding(
// //         padding: const EdgeInsets.all(20),
// //         child: Column(
// //           children: [
// //             /// ACTION BAR
// //             Row(
// //               children: [
// //                 btn("Compare", compare),
// //                 const SizedBox(width: 10),
// //                 btn("Export", exportReport),
// //               ],
// //             ),
// //
// //             Row(
// //               children: [
// //                 Checkbox(
// //                   value: ignoreWhitespace,
// //                   onChanged: (v) {
// //                     setState(() => ignoreWhitespace = v ?? true);
// //                   },
// //                 ),
// //                 const Text(
// //                   "Ignore whitespace",
// //                   style: TextStyle(color: Colors.white),
// //                 ),
// //               ],
// //             ),
// //
// //             const SizedBox(height: 10),
// //
// //             /// SPLIT VIEW
// //             Expanded(
// //               child: ResizableSplitView(
// //                 left: _leftPanel(),
// //                 right: _rightPanel(),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   /// LEFT
// //   Widget _leftPanel() {
// //     return Container(
// //       color: const Color(0xFF111827),
// //       child: Column(
// //         children: [
// //           const SizedBox(height: 10),
// //           const Text("OLD TEXT",
// //               style: TextStyle(color: Colors.white)),
// //           Expanded(
// //             child: TextField(
// //               controller: oldController,
// //               maxLines: null,
// //               expands: true,
// //               style: const TextStyle(color: Colors.white),
// //               decoration: const InputDecoration(
// //                 border: InputBorder.none,
// //                 hintText: "Old text...",
// //                 hintStyle: TextStyle(color: Colors.white38),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   /// RIGHT
// //   Widget _rightPanel() {
// //     return Container(
// //       color: const Color(0xFF111827),
// //       child: Column(
// //         children: [
// //           const SizedBox(height: 10),
// //           const Text("NEW TEXT",
// //               style: TextStyle(color: Colors.white)),
// //           Expanded(
// //             child: TextField(
// //               controller: newController,
// //               maxLines: null,
// //               expands: true,
// //               style: const TextStyle(color: Colors.white),
// //               decoration: const InputDecoration(
// //                 border: InputBorder.none,
// //                 hintText: "New text...",
// //                 hintStyle: TextStyle(color: Colors.white38),
// //               ),
// //             ),
// //           ),
// //
// //           const Divider(color: Colors.white10),
// //
// //           /// RESULT VIEW (Tabbed style)
// //           SizedBox(
// //             height: 200,
// //             child: DefaultTabController(
// //               length: 3,
// //               child: Column(
// //                 children: [
// //                   const TabBar(
// //                     tabs: [
// //                       Tab(text: "Line"),
// //                       Tab(text: "Word"),
// //                       Tab(text: "JSON"),
// //                     ],
// //                   ),
// //
// //                   Expanded(
// //                     child: TabBarView(
// //                       children: [
// //                         /// LINE DIFF
// //                         SingleChildScrollView(
// //                           child: Text(
// //                             diffReport,
// //                             style: const TextStyle(
// //                               color: Colors.white,
// //                               fontFamily: 'monospace',
// //                             ),
// //                           ),
// //                         ),
// //
// //                         /// WORD DIFF
// //                         RichText(
// //                           text: TextSpan(
// //                             children: buildWordDiff(
// //                               oldController.text,
// //                               newController.text,
// //                             ),
// //                           ),
// //                         ),
// //
// //                         /// JSON DIFF
// //                         buildJsonDiff(),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           )
// //         ],
// //       ),
// //     );
// //   }
// // }
//
// ////-------
//
// // import 'package:flutter/material.dart';
// // import '../home_page/widget/resizable_split_view.dart';
// // import '../widget/custom_app_bar_widget.dart';
// //
// // class DiffCheckerPage extends StatefulWidget {
// //   const DiffCheckerPage({super.key});
// //
// //   @override
// //   State<DiffCheckerPage> createState() => _DiffCheckerPageState();
// // }
// //
// // class _DiffCheckerPageState extends State<DiffCheckerPage> {
// //   final oldController = TextEditingController();
// //   final newController = TextEditingController();
// //
// //   bool ignoreWhitespace = true;
// //
// //   List<String> oldLines = [];
// //   List<String> newLines = [];
// //
// //   void compare() {
// //     final oldText = _normalize(oldController.text);
// //     final newText = _normalize(newController.text);
// //
// //     oldLines = oldText.split('\n');
// //     newLines = newText.split('\n');
// //
// //     setState(() {});
// //   }
// //
// //   String _normalize(String text) {
// //     if (ignoreWhitespace) {
// //       return text
// //           .replaceAll(RegExp(r'\s+'), ' ')
// //           .trim();
// //     }
// //     return text;
// //   }
// //
// //   int get maxLines =>
// //       oldLines.length > newLines.length
// //           ? oldLines.length
// //           : newLines.length;
// //
// //   Widget _buildLine(int i) {
// //     final oldLine = i < oldLines.length ? oldLines[i] : "";
// //     final newLine = i < newLines.length ? newLines[i] : "";
// //
// //     final isSame = oldLine == newLine;
// //
// //     if (isSame) {
// //       return Container(
// //         padding: const EdgeInsets.all(10),
// //         margin: const EdgeInsets.only(bottom: 6),
// //         decoration: BoxDecoration(
// //           color: const Color(0xFF0F172A),
// //           borderRadius: BorderRadius.circular(8),
// //         ),
// //         child: Text(
// //           oldLine,
// //           style: const TextStyle(color: Colors.white70),
// //         ),
// //       );
// //     }
// //
// //     return Container(
// //       padding: const EdgeInsets.all(10),
// //       margin: const EdgeInsets.only(bottom: 6),
// //       decoration: BoxDecoration(
// //         borderRadius: BorderRadius.circular(8),
// //       ),
// //       child: Row(
// //         children: [
// //           /// OLD (RED)
// //           Expanded(
// //             child: Container(
// //               padding: const EdgeInsets.all(10),
// //               decoration: BoxDecoration(
// //                 color: Colors.red.withOpacity(0.15),
// //                 borderRadius: BorderRadius.circular(8),
// //                 border: Border.all(color: Colors.redAccent),
// //               ),
// //               child: Text(
// //                 oldLine.isEmpty ? "—" : oldLine,
// //                 style: const TextStyle(
// //                   color: Colors.redAccent,
// //                   fontFamily: 'monospace',
// //                 ),
// //               ),
// //             ),
// //           ),
// //
// //           const SizedBox(width: 8),
// //
// //           /// NEW (GREEN)
// //           Expanded(
// //             child: Container(
// //               padding: const EdgeInsets.all(10),
// //               decoration: BoxDecoration(
// //                 color: Colors.green.withOpacity(0.15),
// //                 borderRadius: BorderRadius.circular(8),
// //                 border: Border.all(color: Colors.greenAccent),
// //               ),
// //               child: Text(
// //                 newLine.isEmpty ? "—" : newLine,
// //                 style: const TextStyle(
// //                   color: Colors.greenAccent,
// //                   fontFamily: 'monospace',
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFF0B1220),
// //       appBar: const CustomAppBarWidget(title: "Diff Checker (Clear View)"),
// //
// //       body: Padding(
// //         padding: const EdgeInsets.all(20),
// //         child: Column(
// //           children: [
// //             /// ACTION BAR
// //             Row(
// //               children: [
// //                 ElevatedButton(
// //                   onPressed: compare,
// //                   child: const Text("Compare"),
// //                 ),
// //                 const SizedBox(width: 10),
// //                 ElevatedButton(
// //                   onPressed: () {
// //                     setState(() {
// //                       oldController.clear();
// //                       newController.clear();
// //                       oldLines = [];
// //                       newLines = [];
// //                     });
// //                   },
// //                   child: const Text("Clear"),
// //                 ),
// //               ],
// //             ),
// //
// //             Row(
// //               children: [
// //                 Checkbox(
// //                   value: ignoreWhitespace,
// //                   onChanged: (v) {
// //                     setState(() => ignoreWhitespace = v ?? true);
// //                   },
// //                 ),
// //                 const Text(
// //                   "Ignore whitespace",
// //                   style: TextStyle(color: Colors.white),
// //                 ),
// //               ],
// //             ),
// //
// //             const SizedBox(height: 10),
// //
// //             /// SPLIT VIEW INPUT + OUTPUT
// //             Expanded(
// //               child: ResizableSplitView(
// //                 left: _inputPanel(),
// //                 right: _resultPanel(),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   /// LEFT INPUT
// //   Widget _inputPanel() {
// //     return Container(
// //       color: const Color(0xFF111827),
// //       child: Column(
// //         children: [
// //           const SizedBox(height: 10),
// //           const Text("INPUT A",
// //               style: TextStyle(color: Colors.white)),
// //           Expanded(
// //             child: TextField(
// //               controller: oldController,
// //               maxLines: null,
// //               expands: true,
// //               style: const TextStyle(color: Colors.white),
// //               decoration: const InputDecoration(
// //                 border: InputBorder.none,
// //                 hintText: "Old text...",
// //                 hintStyle: TextStyle(color: Colors.white38),
// //               ),
// //             ),
// //           ),
// //
// //           const Divider(color: Colors.white10),
// //
// //           const Text("INPUT B",
// //               style: TextStyle(color: Colors.white)),
// //           Expanded(
// //             child: TextField(
// //               controller: newController,
// //               maxLines: null,
// //               expands: true,
// //               style: const TextStyle(color: Colors.white),
// //               decoration: const InputDecoration(
// //                 border: InputBorder.none,
// //                 hintText: "New text...",
// //                 hintStyle: TextStyle(color: Colors.white38),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   /// RIGHT RESULT
// //   Widget _resultPanel() {
// //     if (oldLines.isEmpty && newLines.isEmpty) {
// //       return const Center(
// //         child: Text(
// //           "Click Compare to see differences",
// //           style: TextStyle(color: Colors.white54),
// //         ),
// //       );
// //     }
// //
// //     return ListView.builder(
// //       padding: const EdgeInsets.all(12),
// //       itemCount: maxLines,
// //       itemBuilder: (context, i) => _buildLine(i),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import '../home_page/widget/resizable_split_view.dart';
// import '../widget/custom_app_bar_widget.dart';
//
// class DiffCheckerPage extends StatefulWidget {
//   const DiffCheckerPage({super.key});
//
//   @override
//   State<DiffCheckerPage> createState() => _DiffCheckerPageState();
// }
//
// class _DiffCheckerPageState extends State<DiffCheckerPage> {
//   final oldController = TextEditingController();
//   final newController = TextEditingController();
//
//   final searchController = TextEditingController();
//
//   bool ignoreWhitespace = true;
//
//   List<String> oldLines = [];
//   List<String> newLines = [];
//
//   int diffCount = 0;
//   int addedCount = 0;
//   int removedCount = 0;
//
//   void compare() {
//     final oldText = _normalize(oldController.text);
//     final newText = _normalize(newController.text);
//
//     oldLines = oldText.split('\n');
//     newLines = newText.split('\n');
//
//     _calculateStats();
//
//     setState(() {});
//   }
//
//   void _calculateStats() {
//     diffCount = 0;
//     addedCount = 0;
//     removedCount = 0;
//
//     final max = oldLines.length > newLines.length
//         ? oldLines.length
//         : newLines.length;
//
//     for (int i = 0; i < max; i++) {
//       final a = i < oldLines.length ? oldLines[i] : "";
//       final b = i < newLines.length ? newLines[i] : "";
//
//       if (a != b) {
//         diffCount++;
//
//         if (a.isNotEmpty && b.isEmpty) {
//           removedCount++;
//         } else if (a.isEmpty && b.isNotEmpty) {
//           addedCount++;
//         }
//       }
//     }
//   }
//
//   String _normalize(String text) {
//     if (ignoreWhitespace) {
//       return text.replaceAll(RegExp(r'\s+'), ' ').trim();
//     }
//     return text;
//   }
//
//   bool _matchSearch(String text) {
//     final q = searchController.text.trim().toLowerCase();
//     if (q.isEmpty) return true;
//     return text.toLowerCase().contains(q);
//   }
//
//   int get maxLines =>
//       oldLines.length > newLines.length
//           ? oldLines.length
//           : newLines.length;
//
//   Widget _buildLine(int i) {
//     final oldLine = i < oldLines.length ? oldLines[i] : "";
//     final newLine = i < newLines.length ? newLines[i] : "";
//
//     final isSame = oldLine == newLine;
//
//     if (!_matchSearch(oldLine) && !_matchSearch(newLine)) {
//       return const SizedBox.shrink();
//     }
//
//     if (isSame) {
//       return Container(
//         padding: const EdgeInsets.all(10),
//         margin: const EdgeInsets.only(bottom: 6),
//         decoration: BoxDecoration(
//           color: const Color(0xFF0F172A),
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: Text(
//           oldLine,
//           style: const TextStyle(color: Colors.white70),
//         ),
//       );
//     }
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 6),
//       child: Row(
//         children: [
//           /// OLD
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: Colors.red.withOpacity(0.15),
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.redAccent),
//               ),
//               child: Text(
//                 oldLine.isEmpty ? "—" : oldLine,
//                 style: const TextStyle(
//                   color: Colors.redAccent,
//                   fontFamily: 'monospace',
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 8),
//
//           /// NEW
//           Expanded(
//             child: Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 color: Colors.green.withOpacity(0.15),
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(color: Colors.greenAccent),
//               ),
//               child: Text(
//                 newLine.isEmpty ? "—" : newLine,
//                 style: const TextStyle(
//                   color: Colors.greenAccent,
//                   fontFamily: 'monospace',
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _statsBar() {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       margin: const EdgeInsets.only(bottom: 10),
//       decoration: BoxDecoration(
//         color: const Color(0xFF111827),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _stat("Differences", diffCount, Colors.orange),
//           _stat("Added", addedCount, Colors.green),
//           _stat("Removed", removedCount, Colors.red),
//         ],
//       ),
//     );
//   }
//
//   Widget _stat(String label, int value, Color color) {
//     return Column(
//       children: [
//         Text(
//           "$value",
//           style: TextStyle(
//             color: color,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         Text(label, style: const TextStyle(color: Colors.white54)),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF0B1220),
//       appBar: const CustomAppBarWidget(title: "Advanced Diff Checker"),
//
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             /// ACTION BAR
//             Row(
//               children: [
//                 ElevatedButton(
//                   onPressed: compare,
//                   child: const Text("Compare"),
//                 ),
//                 const SizedBox(width: 10),
//                 ElevatedButton(
//                   onPressed: () {
//                     setState(() {
//                       oldController.clear();
//                       newController.clear();
//                       oldLines = [];
//                       newLines = [];
//                       diffCount = 0;
//                       addedCount = 0;
//                       removedCount = 0;
//                     });
//                   },
//                   child: const Text("Clear"),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 10),
//
//             /// SEARCH BAR
//             TextField(
//               controller: searchController,
//               onChanged: (_) => setState(() {}),
//               style: const TextStyle(color: Colors.white),
//               decoration: InputDecoration(
//                 hintText: "Search differences...",
//                 hintStyle: const TextStyle(color: Colors.white38),
//                 filled: true,
//                 fillColor: const Color(0xFF111827),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 10),
//
//             _statsBar(),
//
//             Expanded(
//               child: ResizableSplitView(
//                 left: _inputPanel(),
//                 right: _resultPanel(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _inputPanel() {
//     return Container(
//       color: const Color(0xFF111827),
//       child: Column(
//         children: [
//           const Text("INPUT A", style: TextStyle(color: Colors.white)),
//           Expanded(
//             child: TextField(
//               controller: oldController,
//               maxLines: null,
//               expands: true,
//               style: const TextStyle(color: Colors.white),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//               ),
//             ),
//           ),
//           const Divider(color: Colors.white10),
//           const Text("INPUT B", style: TextStyle(color: Colors.white)),
//           Expanded(
//             child: TextField(
//               controller: newController,
//               maxLines: null,
//               expands: true,
//               style: const TextStyle(color: Colors.white),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _resultPanel() {
//     if (oldLines.isEmpty && newLines.isEmpty) {
//       return const Center(
//         child: Text(
//           "Click Compare to see differences",
//           style: TextStyle(color: Colors.white54),
//         ),
//       );
//     }
//
//     return ListView.builder(
//       padding: const EdgeInsets.all(12),
//       itemCount: maxLines,
//       itemBuilder: (context, i) => _buildLine(i),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:smart_converter/utils/text_style.dart';
import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

class DiffCheckerPage extends StatefulWidget {
  const DiffCheckerPage({super.key});

  @override
  State<DiffCheckerPage> createState() => _DiffCheckerPageState();
}

class _DiffCheckerPageState extends State<DiffCheckerPage> {
  final oldController = TextEditingController();
  final newController = TextEditingController();
  final searchController = TextEditingController();

  bool ignoreWhitespace = true;

  List<String> oldLines = [];
  List<String> newLines = [];

  int diffCount = 0;
  int addedCount = 0;
  int removedCount = 0;

  void compare() {
    final oldText = _normalize(oldController.text);
    final newText = _normalize(newController.text);

    oldLines = oldText.split('\n');
    newLines = newText.split('\n');

    _calculateStats();

    setState(() {});
  }

  String _normalize(String text) {
    if (ignoreWhitespace) {
      return text.replaceAll(RegExp(r'\s+'), ' ').trim();
    }
    return text;
  }

  void _calculateStats() {
    diffCount = 0;
    addedCount = 0;
    removedCount = 0;

    final max = oldLines.length > newLines.length
        ? oldLines.length
        : newLines.length;

    for (int i = 0; i < max; i++) {
      final a = i < oldLines.length ? oldLines[i] : "";
      final b = i < newLines.length ? newLines[i] : "";

      if (a != b) {
        diffCount++;

        if (a.isNotEmpty && b.isEmpty) {
          removedCount++;
        } else if (a.isEmpty && b.isNotEmpty) {
          addedCount++;
        }
      }
    }
  }

  bool _matchSearch(String text) {
    final q = searchController.text.trim().toLowerCase();
    if (q.isEmpty) return true;
    return text.toLowerCase().contains(q);
  }

  int get maxLines =>
      oldLines.length > newLines.length
          ? oldLines.length
          : newLines.length;

  Widget _buildLine(int i) {
    final oldLine = i < oldLines.length ? oldLines[i] : "";
    final newLine = i < newLines.length ? newLines[i] : "";

    final isSame = oldLine == newLine;

    if (!_matchSearch(oldLine) && !_matchSearch(newLine)) {
      return const SizedBox.shrink();
    }

    if (isSame) {
      return Container(
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.only(bottom: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          oldLine,
          style: AppTextStyle().value14(color: Colors.white70),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          /// OLD
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.redAccent),
              ),
              child: Text(
                oldLine.isEmpty ? "—" : oldLine,
                style:  AppTextStyle().value14(color: Colors.redAccent,),
              ),
            ),
          ),

          const SizedBox(width: 8),

          /// NEW
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.greenAccent),
              ),
              child: Text(
                newLine.isEmpty ? "—" : newLine,
                style:  AppTextStyle().value14(color: Colors.greenAccent,),

              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statsBar() {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _stat("Diff", diffCount, Colors.orange),
          _stat("Added", addedCount, Colors.green),
          _stat("Removed", removedCount, Colors.red),
        ],
      ),
    );
  }

  Widget _stat(String label, int value, Color color) {
    return Column(
      children: [
        Text(
          "$value",
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.white54)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: const CustomAppBarWidget(title: "Diff Checker Pro"),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// ACTION BAR
            Row(
              children: [
                // ElevatedButton(
                //   onPressed: compare,
                //   child: const Text("Compare"),
                // ),
                // const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      oldController.clear();
                      newController.clear();
                      oldLines = [];
                      newLines = [];
                      diffCount = 0;
                      addedCount = 0;
                      removedCount = 0;
                    });
                  },
                  child: const Text("Clear"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            /// IGNORE WHITESPACE TOGGLE
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Switch(
                    value: ignoreWhitespace,
                    onChanged: (value) {
                      setState(() {
                        ignoreWhitespace = value;
                      });
                      compare();
                    },
                    activeColor: Colors.greenAccent,
                  ),
                  SizedBox(width: 10,),
                  const Text(
                    "Ignore whitespace",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // /// SEARCH
            // TextField(
            //   controller: searchController,
            //   onChanged: (_) => setState(() {}),
            //   style: const TextStyle(color: Colors.white),
            //   decoration: InputDecoration(
            //     hintText: "Search differences...",
            //     hintStyle: const TextStyle(color: Colors.white38),
            //     filled: true,
            //     fillColor: const Color(0xFF111827),
            //     border: OutlineInputBorder(
            //       borderRadius: BorderRadius.circular(10),
            //     ),
            //   ),
            // ),
            //
            // const SizedBox(height: 10),

            _statsBar(),

            /// SPLIT VIEW
            Expanded(
              child: ResizableSplitView(
                left: _inputPanel(),
                right: _resultPanel(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inputPanel() {
    return Container(
      color: const Color(0xFF111827),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            const Text("INPUT A", style: TextStyle(color: Colors.white)),
            Expanded(
              child: TextField(
                controller: oldController,
                maxLines: null,
                expands: true,
                onChanged: (_) => compare(),
                style: AppTextStyle().value14(color: Colors.white),
                decoration:  InputDecoration(
                  border: InputBorder.none,
                  hintText: "Input A",
                  hintStyle: AppTextStyle().value14(color: Colors.white54)
                ),
              ),
            ),
            const Divider(color: Colors.white10),
            const Text("INPUT B", style: TextStyle(color: Colors.white)),
            Expanded(
              child: TextField(
                controller: newController,
                maxLines: null,
                expands: true,
                onChanged: (_) => compare(),
                style: AppTextStyle().value14(color: Colors.white),
                decoration:  InputDecoration(
                  border: InputBorder.none,
                    hintText: "Input B",
                    hintStyle: AppTextStyle().value14(color: Colors.white54)
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _resultPanel() {
    if (oldLines.isEmpty && newLines.isEmpty) {
      return  Center(
        child: Text(
          "Click Compare to see differences",
          style: AppTextStyle().value14(color: Colors.greenAccent)
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: maxLines,
      itemBuilder: (context, i) => _buildLine(i),
    );
  }
}