import 'package:flutter/material.dart';

class UrlDecodePage extends StatefulWidget {
  const UrlDecodePage({super.key});

  @override
  State<UrlDecodePage> createState() =>
      _UrlDecodePageState();
}

class _UrlDecodePageState extends State<UrlDecodePage> {
  final input = TextEditingController();
  String result = "";

  void decode() {
    try {
      result = Uri.decodeComponent(
        input.text.trim(),
      );

      setState(() {});
    } catch (_) {
      setState(() {
        result = "Invalid URL";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: input,
            maxLines: 6,
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: decode,
            child: const Text("Decode"),
          ),
          const SizedBox(height: 20),
          SelectableText(result),
        ],
      ),
    );
  }
}