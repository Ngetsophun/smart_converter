import 'package:flutter/material.dart';

class ColorConverterPage extends StatefulWidget {
  const ColorConverterPage({super.key});

  @override
  State<ColorConverterPage> createState() =>
      _ColorConverterPageState();
}

class _ColorConverterPageState
    extends State<ColorConverterPage> {
  final controller = TextEditingController();

  Color preview = Colors.blue;
  String result = "";

  void convert() {
    try {
      String hex =
      controller.text.replaceAll("#", "");

      if (hex.length == 6) {
        hex = "FF$hex";
      }

      preview = Color(
        int.parse(hex, radix: 16),
      );

      result =
      "Color(0x${hex.toUpperCase()})";

      setState(() {});
    } catch (_) {
      result = "Invalid Color";
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "#2196F3",
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: convert,
            child: const Text("Convert"),
          ),
          const SizedBox(height: 20),
          Container(
            width: 120,
            height: 120,
            color: preview,
          ),
          const SizedBox(height: 10),
          SelectableText(result),
        ],
      ),
    );
  }
}