// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:uuid/uuid.dart';
//
// class UuidGeneratorPage extends StatefulWidget {
//   const UuidGeneratorPage({super.key});
//
//   @override
//   State<UuidGeneratorPage> createState() => _UuidGeneratorPageState();
// }
//
// class _UuidGeneratorPageState extends State<UuidGeneratorPage> {
//   final uuid = const Uuid();
//
//   List<String> uuids = [];
//
//   void generateOne() {
//     setState(() {
//       uuids = [uuid.v4()];
//     });
//   }
//
//   void generateTen() {
//     setState(() {
//       uuids = List.generate(
//         10,
//             (_) => uuid.v4(),
//       );
//     });
//   }
//
//   Future<void> copyAll() async {
//     await Clipboard.setData(
//       ClipboardData(
//         text: uuids.join('\n'),
//       ),
//     );
//
//     if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Copied"),
//         ),
//       );
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     generateOne();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: generateOne,
//                   child: const Text("Generate 1"),
//                 ),
//               ),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: ElevatedButton(
//                   onPressed: generateTen,
//                   child: const Text("Generate 10"),
//                 ),
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 10),
//
//           ElevatedButton.icon(
//             onPressed: copyAll,
//             icon: const Icon(Icons.copy),
//             label: const Text("Copy All"),
//           ),
//
//           const SizedBox(height: 16),
//
//           Expanded(
//             child: ListView.builder(
//               itemCount: uuids.length,
//               itemBuilder: (context, index) {
//                 return Card(
//                   child: ListTile(
//                     title: SelectableText(
//                       uuids[index],
//                     ),
//                     trailing: IconButton(
//                       icon: const Icon(Icons.copy),
//                       onPressed: () async {
//                         await Clipboard.setData(
//                           ClipboardData(
//                             text: uuids[index],
//                           ),
//                         );
//
//                         if (mounted) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content: Text("Copied"),
//                             ),
//                           );
//                         }
//                       },
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

class UuidGeneratorPage extends StatefulWidget {
  const UuidGeneratorPage({super.key});

  @override
  State<UuidGeneratorPage> createState() => _UuidGeneratorPageState();
}


class _UuidGeneratorPageState extends State<UuidGeneratorPage> {
  final uuid = const Uuid();

  List<String> uuids = [];

  @override
  void initState() {
    super.initState();
    generateOne();
  }
  void safeSetState(VoidCallback fn) {
    if (!mounted) return;
    Future.microtask(() => setState(fn));
  }
  void generateOne() {
    safeSetState(() {
      uuids = [uuid.v4()];
    });
  }

  void generateTen() {
    setState(() {
      uuids = List.generate(10, (_) => uuid.v4());
    });
  }

  Future<void> copyAll() async {
    await Clipboard.setData(
      ClipboardData(text: uuids.join('\n')),
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Copied All UUIDs")),
      );
    }
  }

  Future<void> copyOne(String value) async {
    await Clipboard.setData(ClipboardData(text: value));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Copied")),
      );
    }
  }

  Widget buildButton(String text, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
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
      appBar: const CustomAppBarWidget(title: "UUID Generator"),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// IMPORTANT FIX → SAFE LAYOUT WRAPPER
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  color: const Color(0xFF0B1220),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth.isInfinite) {
                        return const SizedBox();
                      }

                      return ResizableSplitView(
                        left: _buildLeftPanel(),
                        right: _buildRightPanel(),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// LEFT PANEL (controls)
  Widget _buildLeftPanel() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF111827),
      ),
      child: Column(
        children: [
          Container(
            height: 50,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Text(
              "Controls",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Divider(height: 1),

          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                buildButton("Generate 1", generateOne),
                const SizedBox(height: 10),
                buildButton("Generate 10", generateTen),
                const SizedBox(height: 10),
                buildButton("Copy All", copyAll),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// RIGHT PANEL (list)
  Widget _buildRightPanel() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF111827),
      ),
      child: Column(
        children: [
          Container(
            height: 50,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Text(
              "Generated UUIDs",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Divider(height: 1),

          Expanded(
            child: uuids.isEmpty
                ? const Center(
              child: Text(
                "No UUIDs Generated",
                style: TextStyle(color: Colors.white54),
              ),
            )
                : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: uuids.length,
              separatorBuilder: (_, __) =>
              const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final id = uuids[index];

                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: SelectableText(
                          id,
                          style: const TextStyle(
                            color: Colors.greenAccent,
                            fontFamily: 'monospace',
                            fontSize: 13,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.copy,
                          color: Colors.white70,
                          size: 18,
                        ),
                        onPressed: () => copyOne(id),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}