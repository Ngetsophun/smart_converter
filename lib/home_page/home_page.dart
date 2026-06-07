import 'package:flutter/material.dart';
import 'package:smart_converter/convert_base64_to_image_page/convert_base64_to_image_page.dart';
import 'package:smart_converter/convert_image_to_base64_page/convert_image_to_base64_page.dart';
import 'package:smart_converter/format_to_json_page/format_json_page.dart';
import '../widget/custom_main_app_bar_widget.dart';
import '../widget/tool_tab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ToolTab currentTab = ToolTab.json;

  void onTabChanged(ToolTab tab) {
    setState(() {
      currentTab = tab;
    });
  }

  Widget buildBody() {
    switch (currentTab) {
      case ToolTab.json:
        return FormatJsonPage();

      case ToolTab.base64ToImage:
        return const ConvertBase64ToImagePage();

      case ToolTab.imageToBase64:
        return const ConvertImageToBase64Page();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      body: Column(
        children: [
          CustomMainAppBarWidget(
            selectedTab: currentTab,
            onTabChanged: onTabChanged,
          ),
          Expanded(child: buildBody()),
        ],
      ),
    );
  }
}

class _Screen extends StatelessWidget {
  final String title;

  const _Screen({required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}