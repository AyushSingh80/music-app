import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';

String rgbToHex(Color color) {
  return '${color.red8bit.toRadixString(16).padLeft(2, '0')}${color.green8bit.toRadixString(16).padLeft(2, '0')}${color.blue8bit.toRadixString(16).padLeft(2, '0')}';
}

Color hexToColor(String hexCode) {
  return Color(int.parse(hexCode, radix: 16) + 0xFF000000);
}

void showSnackBar(BuildContext context, String content) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(content.toString())));
}

Future<File?> pickImage() async {
  try {
    final filepickerRes = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
    if (filepickerRes != null) {
      return File(filepickerRes.files.first.xFile.path);
    }
  } catch (e) {
    print(e);
    return null;
  }
}

Future<File?> pickAudio() async {
  try {
    final filepickerRes = await FilePicker.platform.pickFiles(
      type: FileType.audio,
    );
    if (filepickerRes != null) {
      return File(filepickerRes.files.first.xFile.path);
    }
  } catch (e) {
    print(e);
    return null;
  }
}
