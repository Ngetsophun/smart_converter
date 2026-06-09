import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

class TimestampPage extends StatefulWidget {
  const TimestampPage({super.key});

  @override
  State<TimestampPage> createState() => _TimestampPageState();
}

class _TimestampPageState extends State<TimestampPage> {
  final controller = TextEditingController();
  String result = "";
  String unixTimestamp = '';
  String milliseconds = '';

  void convert() {
    final input = controller.text.trim();

    if (input.isEmpty) {
      setState(() {
        result = '';
        unixTimestamp = '';
        milliseconds = '';
      });
      return;
    }

    try {
      if (RegExp(r'^\d+$').hasMatch(input)) {
        final value = int.parse(input);

        final date =
        DateTime.fromMillisecondsSinceEpoch(
          input.length == 10
              ? value * 1000
              : value,
        );

        setState(() {
          result = date.toString();
          unixTimestamp =
              (date.millisecondsSinceEpoch ~/ 1000)
                  .toString();
          milliseconds =
              date.millisecondsSinceEpoch.toString();
        });
      } else {
        final date = DateTime.parse(input);

        setState(() {
          result = date.toString();
          unixTimestamp =
              (date.millisecondsSinceEpoch ~/ 1000)
                  .toString();
          milliseconds =
              date.millisecondsSinceEpoch.toString();
        });
      }
    } catch (_) {
      setState(() {
        result = 'Invalid Input';
        unixTimestamp = '';
        milliseconds = '';
      });
    }
  }
  void copyResult() {
    Clipboard.setData(
      ClipboardData(text: result),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Copied'),
      ),
    );
  }
  void fillCurrentTimestamp() {
    controller.text =
        (DateTime.now().millisecondsSinceEpoch ~/ 1000)
            .toString();

    convert();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: const CustomAppBarWidget(
        title: "Timestamp Converter",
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
          _header(
            "Input",
            trailing: TextButton(
              onPressed: fillCurrentTimestamp,
              child: const Text("Now"),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: controller,
                expands: true,
                maxLines: null,
                style: const TextStyle(
                  color: Colors.white,
                ),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText:
                  "1750000000\n2026-01-01 12:00:00",
                  hintStyle: TextStyle(
                    color: Colors.white38,
                  ),
                ),
                onChanged: (_) => convert(),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildOutputPanel() {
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
          _header(
            "Result",
            trailing: IconButton(
              onPressed: copyResult,
              icon: const Icon(
                Icons.copy,
                color: Colors.white70,
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: result.isEmpty
                  ? const Center(
                child: Text(
                  "Enter a timestamp",
                  style: TextStyle(
                    color: Colors.white54,
                  ),
                ),
              )
                  : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    _resultCard(
                      "Date Time",
                      result,
                    ),

                    _resultCard(
                      "Unix Seconds",
                      unixTimestamp,
                    ),

                    _resultCard(
                      "Milliseconds",
                      milliseconds,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _resultCard(
      String title,
      String value,
      ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1220),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          SelectableText(
            value,
            style: const TextStyle(
              color: Colors.greenAccent,
              fontFamily: 'JetBrainsMono',
            ),
          ),
        ],
      ),
    );
  }
  Widget _header(
      String title, {
        Widget? trailing,
      }) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}