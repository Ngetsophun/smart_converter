import 'package:flutter/material.dart';

class RegexTesterPage extends StatefulWidget {
  const RegexTesterPage({super.key});

  @override
  State<RegexTesterPage> createState() =>
      _RegexTesterPageState();
}

class _RegexTesterPageState
    extends State<RegexTesterPage> {
  final regexController = TextEditingController();
  final textController = TextEditingController();

  bool? matched;

  void testRegex() {
    try {
      final regex =
      RegExp(regexController.text.trim());

      matched = regex.hasMatch(
        textController.text,
      );

      setState(() {});
    } catch (_) {
      matched = false;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView(
        children: [
          TextField(
            controller: regexController,
            decoration: const InputDecoration(
              labelText: "Regex Pattern",
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: textController,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: "Test Text",
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: testRegex,
            child: const Text("Test"),
          ),
          const SizedBox(height: 20),
          if (matched != null)
            Text(
              matched!
                  ? "Matched ✅"
                  : "Not Matched ❌",
              style: TextStyle(
                fontSize: 18,
                color: matched!
                    ? Colors.green
                    : Colors.red,
              ),
            ),
        ],
      ),
    );
  }
}