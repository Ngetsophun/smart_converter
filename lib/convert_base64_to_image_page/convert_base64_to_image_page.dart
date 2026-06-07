import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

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

  void _convertToImage() {
    try {
      String input = _controller.text.trim();

      if (input.isEmpty) {
        setState(() {
          _error = "Please enter a Base64 string.";
          _imageBytes = null;
        });
        return;
      }

      // Remove data:image/png;base64, if present
      if (input.contains(',')) {
        input = input.split(',').last;
      }

      final bytes = base64Decode(input);

      setState(() {
        _imageBytes = bytes;
        _error = null;
      });
    } catch (e) {
      setState(() {
        _imageBytes = null;
        _error = "Invalid Base64 string.";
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

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      appBar: AppBar(
        title: const Text("Base64 → Image"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 8,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Paste Base64 string here...",
                hintStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _convertToImage,
                    child: const Text("Convert"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _clear,
                    child: const Text("Clear"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),

            if (_imageBytes != null)
              Expanded(
                child: Center(
                  child: InteractiveViewer(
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
    );
  }
}