import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../home_page/widget/resizable_split_view.dart';
import '../widget/custom_app_bar_widget.dart';

class ConvertBase64ToImagePage extends StatefulWidget {
  const ConvertBase64ToImagePage({super.key});

  @override
  State<ConvertBase64ToImagePage> createState() =>
      _ConvertBase64ToImagePageState();
}

class _ConvertBase64ToImagePageState
    extends State<ConvertBase64ToImagePage> {
  final TextEditingController _controller = TextEditingController();

  Uint8List? _imageBytes;
  String? _error;
  bool _isLoading = false;
  Future<void> _convertToImage() async {
    final input = _controller.text.trim();

    if (input.isEmpty) {
      setState(() {
        _error = "Please enter a Base64 string.";
        _imageBytes = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
      _imageBytes = null;
    });

    try {
      await Future.delayed(const Duration(milliseconds: 200)); // smooth UI

      String cleanInput = input;

      if (cleanInput.contains(',')) {
        cleanInput = cleanInput.split(',').last;
      }

      final bytes = base64Decode(cleanInput);

      setState(() {
        _imageBytes = bytes;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = "Invalid Base64 string.";
        _isLoading = false;
      });
    }
  }

  void _clear() {
    _controller.clear();

    setState(() {
      _imageBytes = null;
      _error = null;
    });
  }

  void _onPasteAutoConvert() {
    Future.delayed(const Duration(milliseconds: 100), () {
      _convertToImage();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: CustomAppBarWidget(
        title: "Base64 To Image",

      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (_error != null)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _error!,
                  style: const TextStyle(
                    color: Colors.red,
                  ),
                ),
              ),

            Expanded(
              child: ResizableSplitView(
                left: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF111827),
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(10),bottomLeft: Radius.circular(10)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 50,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Base64 Input",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: _clear,
                              icon: const Icon(Icons.clear),
                              label: const Text("Clear"),
                            ),

                          ],
                        ),
                      ),

                      const Divider(height: 1),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: Colors.white10),
                            ),
                            child: TextField(
                              controller: _controller,
                              expands: true,
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                              style: const TextStyle(color: Colors.white,fontSize: 13),
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: "Paste Base64 string here...",
                                hintStyle: TextStyle(color: Colors.white),
                                contentPadding: EdgeInsets.all(10)
                              ),
                              onChanged: (value) {
                                if (value.length > 200) {
                                  _onPasteAutoConvert();
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                right: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF111827),
                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(10),topRight: Radius.circular(10)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        height: 50,
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: const Text(
                          "Image Preview",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const Divider(height: 1),

                      Expanded(
                        child: Center(
                          child: _isLoading
                              ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              CircularProgressIndicator(),
                              SizedBox(height: 12),
                              Text(
                                "Generating image...",
                                style: TextStyle(color: Colors.white54),
                              ),
                            ],
                          )
                              : _imageBytes == null
                              ? const Text(
                            "Image Preview",
                            style: TextStyle(color: Colors.white54),
                          )
                              : InteractiveViewer(
                            minScale: 0.5,
                            maxScale: 8,
                            child: Image.memory(
                              _imageBytes!,
                              fit: BoxFit.contain,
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

