import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:flutter/src/services/asset_manifest.dart' as flutter_asset;
import 'package:google_fonts/src/asset_manifest.dart' as google_fonts_asset;

class FileUtils {
  static Future<String> get getFilePath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  static Future<File> get getFile async {

    final path = await getFilePath;
    print(path);
    return File('$path');
  }

  static Future<File> saveToFile(var data) async {
    final file = await getFile;
    return file.writeAsString(data,mode:FileMode.append );
  }

  static Future<String> readFromFile() async {
    try {
      final file = await getFile;
      String fileContents = await file.readAsString();
      return fileContents;
    } catch (e) {
      return "";
    }
  }
}