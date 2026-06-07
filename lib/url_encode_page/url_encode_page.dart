// import 'package:flutter/material.dart';
//
// class UrlEncodePage extends StatefulWidget {
//   const UrlEncodePage({super.key});
//
//   @override
//   State<UrlEncodePage> createState() => _UrlEncodePageState();
// }
//
// class _UrlEncodePageState extends State<UrlEncodePage> {
//   final TextEditingController inputController = TextEditingController();
//   final TextEditingController outputController = TextEditingController();
//
//   void encode() {
//     outputController.text =
//         Uri.encodeComponent(inputController.text.trim());
//   }
//
//   void decode() {
//     try {
//       outputController.text =
//           Uri.decodeComponent(inputController.text.trim());
//     } catch (_) {
//       outputController.text = "Invalid URL Encoded String";
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           TextField(
//             controller: inputController,
//             maxLines: 6,
//             decoration: const InputDecoration(
//               labelText: "Input",
//               border: OutlineInputBorder(),
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           Row(
//             children: [
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: encode,
//                   child: const Text("Encode"),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: decode,
//                   child: const Text("Decode"),
//                 ),
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 16),
//
//           TextField(
//             controller: outputController,
//             maxLines: 8,
//             readOnly: true,
//             decoration: const InputDecoration(
//               labelText: "Result",
//               border: OutlineInputBorder(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

class UrlEncodePage extends StatefulWidget {
  const UrlEncodePage({super.key});

  @override
  State<UrlEncodePage> createState() => _UrlEncodePageState();
}

class _UrlEncodePageState extends State<UrlEncodePage> {
  final TextEditingController inputController = TextEditingController();
  final TextEditingController outputController = TextEditingController();

  void encode() {
    setState(() {
      outputController.text =
          Uri.encodeComponent(inputController.text.trim());
    });
  }

  void decode() {
    try {
      setState(() {
        outputController.text =
            Uri.decodeComponent(inputController.text.trim());
      });
    } catch (_) {
      setState(() {
        outputController.text = "Invalid URL Encoded String";
      });
    }
  }

  void clearAll() {
    setState(() {
      inputController.clear();
      outputController.clear();
    });
  }

  Widget buildButton(String text, VoidCallback onTap) {
    return Expanded(
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1F2937),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: const CustomAppBarWidget(title: "URL Encode / Decode"),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// ACTION BAR
            Row(
              children: [
                buildButton("Encode", encode),
                const SizedBox(width: 10),
                buildButton("Decode", decode),
                const SizedBox(width: 10),
                buildButton("Clear", clearAll),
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

  /// LEFT PANEL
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
              "Input",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(height: 1),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: inputController,
                maxLines: null,
                expands: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Enter text or encoded URL...",
                  hintStyle: TextStyle(color: Colors.white38),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// RIGHT PANEL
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
            child: const Text(
              "Output",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(height: 1),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SelectableText(
                outputController.text.isEmpty
                    ? "Result will appear here..."
                    : outputController.text,
                style: const TextStyle(
                  color: Colors.greenAccent,
                  fontSize: 13,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}