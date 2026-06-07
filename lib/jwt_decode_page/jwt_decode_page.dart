// import 'dart:convert';
//
// import 'package:flutter/material.dart';
//
// class JwtDecoderPage extends StatefulWidget {
//   const JwtDecoderPage({super.key});
//
//   @override
//   State<JwtDecoderPage> createState() => _JwtDecoderPageState();
// }
//
// class _JwtDecoderPageState extends State<JwtDecoderPage> {
//   final TextEditingController jwtController = TextEditingController();
//
//   String header = '';
//   String payload = '';
//
//   String normalize(String str) {
//     return base64Url.normalize(str);
//   }
//
//   void decodeJwt() {
//     try {
//       final parts = jwtController.text.trim().split('.');
//
//       if (parts.length != 3) {
//         throw Exception();
//       }
//
//       final headerJson = utf8.decode(
//         base64Url.decode(
//           normalize(parts[0]),
//         ),
//       );
//
//       final payloadJson = utf8.decode(
//         base64Url.decode(
//           normalize(parts[1]),
//         ),
//       );
//
//       setState(() {
//         header = const JsonEncoder.withIndent('  ')
//             .convert(jsonDecode(headerJson));
//
//         payload = const JsonEncoder.withIndent('  ')
//             .convert(jsonDecode(payloadJson));
//       });
//     } catch (_) {
//       setState(() {
//         header = "Invalid JWT";
//         payload = "";
//       });
//     }
//   }
//
//   Widget buildCard(String title, String value) {
//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               style: const TextStyle(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 8),
//             SelectableText(value),
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: ListView(
//         children: [
//           TextField(
//             controller: jwtController,
//             maxLines: 5,
//             decoration: const InputDecoration(
//               labelText: "JWT Token",
//               border: OutlineInputBorder(),
//             ),
//           ),
//
//           const SizedBox(height: 16),
//
//           ElevatedButton(
//             onPressed: decodeJwt,
//             child: const Text("Decode JWT"),
//           ),
//
//           const SizedBox(height: 16),
//
//           if (header.isNotEmpty) buildCard("Header", header),
//
//           if (payload.isNotEmpty) buildCard("Payload", payload),
//         ],
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

class JwtDecoderPage extends StatefulWidget {
  const JwtDecoderPage({super.key});

  @override
  State<JwtDecoderPage> createState() => _JwtDecoderPageState();
}

class _JwtDecoderPageState extends State<JwtDecoderPage> {
  final TextEditingController jwtController = TextEditingController();

  String header = '';
  String payload = '';

  bool isLoading = false;

  String normalize(String str) {
    return base64Url.normalize(str);
  }

  String formatJson(String jsonStr) {
    try {
      final obj = jsonDecode(jsonStr);
      return const JsonEncoder.withIndent('  ').convert(obj);
    } catch (_) {
      return jsonStr;
    }
  }

  Future<void> decodeJwt() async {
    setState(() {
      isLoading = true;
      header = '';
      payload = '';
    });

    await Future.delayed(const Duration(milliseconds: 200));

    try {
      final parts = jwtController.text.trim().split('.');

      if (parts.length != 3) {
        throw Exception("Invalid JWT");
      }

      final headerJson = utf8.decode(
        base64Url.decode(normalize(parts[0])),
      );

      final payloadJson = utf8.decode(
        base64Url.decode(normalize(parts[1])),
      );

      setState(() {
        header = formatJson(headerJson);
        payload = formatJson(payloadJson);
        isLoading = false;
      });
    } catch (_) {
      setState(() {
        header = "Invalid JWT";
        payload = "";
        isLoading = false;
      });
    }
  }

  void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Copied to clipboard")),
    );
  }

  Widget buildPanel({
    required String title,
    required String value,
    required VoidCallback onCopy,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          /// HEADER
          Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: const BoxDecoration(
              color: Color(0xFF111827),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
            ),
            child: Row(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: onCopy,
                  icon: const Icon(
                    Icons.copy,
                    size: 18,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          /// CONTENT
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              child: SingleChildScrollView(
                child: SelectableText(
                  value.isEmpty ? "{}" : value,
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 12.5,
                    height: 1.4,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: const CustomAppBarWidget(title: "JWT Decoder"),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [


            /// SPLIT VIEW
            Expanded(
              child: ResizableSplitView(
                left: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF111827),
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(10),bottomLeft: Radius.circular(10)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 50,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            alignment: Alignment.centerLeft,
                            child: const Text(
                              "JWT Input",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: ElevatedButton.icon(
                              onPressed: decodeJwt,
                              icon: const Icon(Icons.lock_open),
                              label: const Text("Decode JWT"),
                            ),
                          )
                        ],
                      ),
                      const Divider(height: 1),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.white10),
                            ),
                            child: TextField(
                              controller: jwtController,
                              maxLines: null,
                              expands: true,
                              style: const TextStyle(color: Colors.white),
                              
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: "Paste JWT token here...",
                                hintStyle: TextStyle(color: Colors.white38),
                                contentPadding: EdgeInsets.all(10)
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                right: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF111827),
                    borderRadius: BorderRadius.only(topRight: Radius.circular(10),bottomRight: Radius.circular(10)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 50,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        alignment: Alignment.centerLeft,
                        child: const Text(
                          "Decoded Output",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Divider(height: 1),

                      Expanded(
                        child: isLoading
                            ? const Center(
                          child: CircularProgressIndicator(),
                        )
                            : Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              Expanded(
                                child: buildPanel(
                                  title: "HEADER",
                                  value: header,
                                  onCopy: () =>
                                      copyToClipboard(header),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Expanded(
                                child: buildPanel(
                                  title: "PAYLOAD",
                                  value: payload,
                                  onCopy: () =>
                                      copyToClipboard(payload),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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