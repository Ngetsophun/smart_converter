import 'package:flutter/material.dart';
import 'package:smart_converter/convert_base64_to_image_page/convert_base64_to_image_page.dart';
import 'package:smart_converter/convert_image_to_base64_page/convert_image_to_base64_page.dart';
import 'package:smart_converter/format_to_json_page/format_json_page.dart';
import 'package:smart_converter/home_page/widget/custom_side_bar_widget.dart';
import '../ads_mob_page/ads_mob_page.dart';
import '../color_converter_page/color_converter_page.dart';
import '../diff_checker_page/diff_checker_page.dart';
import '../jwt_decode_page/jwt_decode_page.dart';
import '../regex_tester_page/regex_tester_page.dart';
import '../sql_formatter_page/sql_formatter_pag.dart';
import '../time_page/time_page.dart';
import '../url_decode_page/url_decode_page.dart';
import '../url_encode_page/url_encode_page.dart';
import '../uuid_generate_page/uuid_generate_page.dart';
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
        return const FormatJsonPage();

      case ToolTab.base64ToImage:
        return const ConvertBase64ToImagePage();

      case ToolTab.imageToBase64:
        return const ConvertImageToBase64Page();

      case ToolTab.urlEncode:
        return const UrlEncodePage();
      //
      // case ToolTab.urlDecode:
      //   return const UrlDecodePage();

      case ToolTab.jwtDecoder:
        return const JwtDecoderPage();

      case ToolTab.uuidGenerator:
        return const UuidGeneratorPage();

      case ToolTab.unixTimestamp:
        return const TimestampPage();

      case ToolTab.regexTester:
        return const RegexTesterPage();

      case ToolTab.textCompare:
        return const DiffCheckerPage();

      case ToolTab.colorConverter:
        return const ColorConverterPage();

      case ToolTab.sqlFormatter:
        return const SqlFormatterPage();
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
        body: Row(
          children: [
            CustomSidebarWidget(
              selectedTab: currentTab,
              onTabChanged: onTabChanged,
            ),

            Expanded(
              child: Container(
                color: const Color(0xFF0B1220),
                child: buildBody(),
              ),
            ),

          ],
        ),
      // bottomNavigationBar: const AdsMobPage(),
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