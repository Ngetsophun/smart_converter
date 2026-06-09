import 'package:flutter/material.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../utils/text_style.dart';
import '../widget/custom_app_bar_widget.dart';

class ColorConverterPage extends StatefulWidget {
  const ColorConverterPage({super.key});

  @override
  State<ColorConverterPage> createState() => _ColorConverterPageState();
}

class _ColorConverterPageState extends State<ColorConverterPage> {
  final TextEditingController controller = TextEditingController();

  Color previewColor = const Color(0xFF2196F3);
  String result = "Color(0xFF2196F3)";
  void convertColor() {
    final value =
    controller.text.trim().replaceAll('#', '');

    if (value.isEmpty) {
      setState(() {
        result = '';
      });
      return;
    }

    try {
      String hex = value;

      if (hex.length == 6) {
        hex = 'FF$hex';
      }

      final color =
      Color(int.parse(hex, radix: 16));

      setState(() {
        previewColor = color;
        result =
        'Color(0x${hex.toUpperCase()})';
      });
    } catch (_) {
      setState(() {
        result = 'Invalid HEX Color';
      });
    }
  }


  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: const CustomAppBarWidget(
        title: "Color Converter",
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
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.centerLeft,
            child: Text(
              "HEX Input",
              style: AppTextStyle().value14(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Divider(height: 1),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: controller,
                maxLines: null,
                expands: true,
                style: AppTextStyle().value14(
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "#2196F3",
                  hintStyle: AppTextStyle().value14(
                    color: Colors.white38,
                  ),
                ),
                onChanged: (_) => convertColor(),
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
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Preview",
                  style: AppTextStyle().value14(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ],
            ),
          ),

          const Divider(height: 1),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Center(
                    child: Container(
                      width: 220,
                      height: 220,
                      decoration: BoxDecoration(
                        color: previewColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: previewColor.withOpacity(.4),
                            blurRadius: 20,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0B1220),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: SelectableText(
                      result,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'JetBrainsMono',
                        fontSize: 14,
                        color: Colors.greenAccent,
                      ),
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
}