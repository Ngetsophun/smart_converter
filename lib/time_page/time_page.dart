import 'package:flutter/material.dart';

class TimestampPage extends StatefulWidget {
  const TimestampPage({super.key});

  @override
  State<TimestampPage> createState() => _TimestampPageState();
}

class _TimestampPageState extends State<TimestampPage> {
  final controller = TextEditingController();
  String result = "";

  void convert() {
    try {
      final input = controller.text.trim();

      if (RegExp(r'^\d+$').hasMatch(input)) {
        final timestamp = int.parse(input);

        final date = DateTime.fromMillisecondsSinceEpoch(
          timestamp.toString().length == 10
              ? timestamp * 1000
              : timestamp,
        );

        result = date.toString();
      } else {
        final date = DateTime.parse(input);

        result =
            (date.millisecondsSinceEpoch ~/ 1000).toString();
      }

      setState(() {});
    } catch (_) {
      setState(() {
        result = "Invalid Input";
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
            controller: controller,
            decoration: const InputDecoration(
              hintText:
              "Timestamp or 2026-01-01 12:00:00",
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: convert,
            child: const Text("Convert"),
          ),
          const SizedBox(height: 20),
          SelectableText(result),
        ],
      ),
    );
  }
}