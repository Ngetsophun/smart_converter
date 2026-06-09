import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smart_converter/utils/text_style.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

class RegexTesterPage extends StatefulWidget {
  const RegexTesterPage({super.key});

  @override
  State<RegexTesterPage> createState() => _RegexTesterPageState();
}

class _RegexTesterPageState extends State<RegexTesterPage> {
  final regexController = TextEditingController();
  final textController = TextEditingController();

  bool? matched;
  String errorMessage = '';
  List<String> matches = [];

  @override
  void dispose() {
    regexController.dispose();
    textController.dispose();
    super.dispose();
  }

  void testRegex() {
    try {
      final pattern = regexController.text.trim();

      if (pattern.isEmpty) {
        setState(() {
          matched = null;
          matches.clear();
          errorMessage = '';
        });
        return;
      }

      final regex = RegExp(pattern);

      final foundMatches = regex
          .allMatches(textController.text)
          .map((e) => e.group(0) ?? '')
          .where((e) => e.isNotEmpty)
          .toList();

      setState(() {
        matches = foundMatches;
        matched = foundMatches.isNotEmpty;
        errorMessage = '';
      });
    } catch (e) {
      setState(() {
        matched = false;
        matches.clear();
        errorMessage = 'Invalid Regex Pattern';
      });
    }
  }

  void copyMatches() {
    if (matches.isEmpty) return;

    Clipboard.setData(
      ClipboardData(
        text: matches.join('\n'),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Matches copied"),
      ),
    );
  }

  Widget _header(String title, {Widget? trailing}) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFF374151),
          ),
        ),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: AppTextStyle().value14(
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
          _header("Regex Input"),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  TextField(
                    controller: regexController,
                    style: AppTextStyle().value14(
                      color: Colors.white,
                    ),
                    decoration: InputDecoration(
                      labelText: "Regex Pattern",
                      labelStyle: AppTextStyle().value14(
                        color: Colors.white70,
                      ),
                      hintText: r'^[a-zA-Z]+$',
                      hintStyle: AppTextStyle().value14(
                        color: Colors.white38,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (_) => testRegex(),
                  ),

                  const SizedBox(height: 16),

                  Expanded(
                    child: TextField(
                      controller: textController,
                      expands: true,
                      maxLines: null,
                      style: AppTextStyle().value14(
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        labelText: "Test Text",
                        alignLabelWithHint: true,
                        labelStyle: AppTextStyle().value14(
                          color: Colors.white70,
                        ),
                        hintText: "Enter text here...",
                        hintStyle: AppTextStyle().value14(
                          color: Colors.white38,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onChanged: (_) => testRegex(),
                    ),
                  ),
                ],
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
            trailing: matches.isNotEmpty
                ? IconButton(
              onPressed: copyMatches,
              icon: const Icon(
                Icons.copy,
                color: Colors.white70,
              ),
            )
                : null,
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: errorMessage.isNotEmpty
                  ? Center(
                child: Text(
                  errorMessage,
                  style: AppTextStyle().value14(
                    color: Colors.redAccent,
                  ),
                ),
              )
                  : Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: matched == true
                          ? Colors.green.withOpacity(.15)
                          : Colors.red.withOpacity(.15),
                      borderRadius:
                      BorderRadius.circular(10),
                      border: Border.all(
                        color: matched == true
                            ? Colors.green
                            : Colors.red,
                      ),
                    ),
                    child: Text(
                      matched == null
                          ? "Enter regex pattern"
                          : matched!
                          ? "MATCHED ✅"
                          : "NOT MATCHED ❌",
                      style: AppTextStyle().value14(
                        color: matched == true
                            ? Colors.greenAccent
                            : Colors.redAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Matches (${matches.length})",
                    style: AppTextStyle().value14(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Expanded(
                    child: matches.isEmpty
                        ? Center(
                      child: Text(
                        "No matches found",
                        style:
                        AppTextStyle().value14(
                          color: Colors.white54,
                        ),
                      ),
                    )
                        : ListView.builder(
                      itemCount: matches.length,
                      itemBuilder: (_, index) {
                        return Container(
                          margin:
                          const EdgeInsets.only(
                            bottom: 10,
                          ),
                          padding:
                          const EdgeInsets.all(
                            12,
                          ),
                          decoration:
                          BoxDecoration(
                            color: const Color(
                              0xFF0B1220,
                            ),
                            borderRadius:
                            BorderRadius
                                .circular(10),
                          ),
                          child:
                          SelectableText(
                            matches[index],
                            style:
                            AppTextStyle()
                                .value14(
                              color: Colors
                                  .greenAccent,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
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
      appBar: const CustomAppBarWidget(
        title: "Regex Tester",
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
}