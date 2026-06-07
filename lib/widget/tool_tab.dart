import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

enum ToolTab {
  json,
  base64ToImage,
  imageToBase64,

  urlEncode,
  urlDecode,

  jwtDecoder,
  uuidGenerator,
  unixTimestamp,

  regexTester,
  textCompare,

  colorConverter,
  sqlFormatter,
}

extension ToolTabExtension on ToolTab {
  String get title {
    switch (this) {
      case ToolTab.json:
        return "JSON";

      case ToolTab.base64ToImage:
        return "B64 → Img";

      case ToolTab.imageToBase64:
        return "Img → B64";

      case ToolTab.urlEncode:
        return "Encode";

      case ToolTab.urlDecode:
        return "Decode";

      case ToolTab.jwtDecoder:
        return "JWT";

      case ToolTab.uuidGenerator:
        return "UUID";

      case ToolTab.unixTimestamp:
        return "Time";

      case ToolTab.regexTester:
        return "Regex";

      case ToolTab.textCompare:
        return "Diff";

      case ToolTab.colorConverter:
        return "Color";

      case ToolTab.sqlFormatter:
        return "SQL";
    }
  }

  IconData get icon {
    switch (this) {
      case ToolTab.json:
        return Icons.data_object;

      case ToolTab.base64ToImage:
        return Icons.image;

      case ToolTab.imageToBase64:
        return Icons.photo_camera;

      case ToolTab.urlEncode:
        return Icons.link;

      case ToolTab.urlDecode:
        return Icons.link_off;

      case ToolTab.jwtDecoder:
        return Icons.key;

      case ToolTab.uuidGenerator:
        return Icons.fingerprint;

      case ToolTab.unixTimestamp:
        return Icons.access_time;

      case ToolTab.regexTester:
        return Icons.search;

      case ToolTab.textCompare:
        return Icons.compare;

      case ToolTab.colorConverter:
        return Icons.palette;

      case ToolTab.sqlFormatter:
        return Icons.storage;
    }
  }
}