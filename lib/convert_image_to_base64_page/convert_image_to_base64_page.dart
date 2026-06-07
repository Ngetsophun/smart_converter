import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

class ConvertImageToBase64Page extends StatefulWidget {
  const ConvertImageToBase64Page({super.key});

  @override
  State<ConvertImageToBase64Page> createState() =>
      _ConvertImageToBase64PageState();
}

class _ConvertImageToBase64PageState extends State<ConvertImageToBase64Page> {
  Uint8List? _imageBytes;
  String? _base64;

  Future<void> pickImage() async {
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true,
    );

    if (result == null || result.files.isEmpty) return;

    final bytes = result.files.first.bytes;

    if (bytes == null) return;

    setState(() {
      _imageBytes = bytes;
      _base64 = base64Encode(bytes);
    });
  }

  void copyBase64() {
    if (_base64 == null) return;

    Clipboard.setData(ClipboardData(text: _base64!));

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Copied to clipboard")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: CustomAppBarWidget(title: "Image To Base64"),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: ResizableSplitView(
                left: Container(
                  height: MediaQuery.of(context).size.height,
                  decoration: BoxDecoration(
                    color: const Color(0xFF111827),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 50,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Image",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                          ],
                        ),
                      ),

                      const Divider(height: 1),

                      Expanded(
                        child: InkWell(
                          onTap: pickImage,
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.white10),
                            ),
                            margin: EdgeInsets.all(16),
                            child: _imageBytes == null
                                ? const Center(
                              child: Text(
                                "Pick Image Here",
                                style: TextStyle(
                                  color: Colors.white54,
                                  fontSize: 16,
                                ),
                              ),
                            )
                                : Padding(
                              padding: const EdgeInsets.all(16),
                              child: InteractiveViewer(
                                child: Image.memory(
                                  _imageBytes!,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),

                      )
                    ],
                  ),

                ),

                right: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF111827),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      bottomRight: Radius.circular(10),
                    ),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 50,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Base64 Output",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: copyBase64,
                              icon: const Icon(Icons.copy),
                              label: const Text("Copy Base64"),
                            ),
                          ],
                        ),
                      ),

                      const Divider(height: 1),

                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F172A),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white10),
                          ),
                          margin: EdgeInsets.all(16),
                          padding: EdgeInsets.all(10),
                          child: _base64 == null
                              ? const Center(
                            child: Text(
                              "Base64 Output",
                              style: TextStyle(color: Colors.white54),
                            ),
                          )
                              : SingleChildScrollView(
                            child: SelectableText(
                              _base64!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),


                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
