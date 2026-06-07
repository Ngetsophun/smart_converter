import 'package:flutter/material.dart';

enum ToolTab {
  json,
  base64ToImage,
  imageToBase64,
}

extension ToolTabExtension on ToolTab {
  String get title {
    switch (this) {
      case ToolTab.json:
        return "JSON";
      case ToolTab.base64ToImage:
        return "Base64 → Image";
      case ToolTab.imageToBase64:
        return "Image → Base64";
    }
  }

  IconData get icon {
    switch (this) {
      case ToolTab.json:
        return Icons.data_object;
      case ToolTab.base64ToImage:
        return Icons.image;
      case ToolTab.imageToBase64:
        return Icons.transform;
    }
  }
}