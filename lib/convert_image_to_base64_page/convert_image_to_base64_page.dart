import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_picker/file_picker.dart';

class ConvertImageToBase64Page extends StatefulWidget {
  const ConvertImageToBase64Page({super.key});

  @override
  State<ConvertImageToBase64Page> createState() =>
      _ConvertImageToBase64PageState();
}

class _ConvertImageToBase64PageState
    extends State<ConvertImageToBase64Page> {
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

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Copied to clipboard")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: AppBar(title: const Text("Image → Base64")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: pickImage,
              child: const Text("Pick Image"),
            ),

            const SizedBox(height: 16),

            if (_imageBytes != null)
              Image.memory(_imageBytes!, height: 200),

            const SizedBox(height: 16),

            if (_base64 != null)
              Expanded(
                child: SingleChildScrollView(
                  child: SelectableText(
                    _base64!,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ),

            const SizedBox(height: 10),

            if (_base64 != null)
              ElevatedButton.icon(
                onPressed: copyBase64,
                icon: const Icon(Icons.copy),
                label: const Text("Copy"),
              ),
          ],
        ),
      ),
    );
  }
}