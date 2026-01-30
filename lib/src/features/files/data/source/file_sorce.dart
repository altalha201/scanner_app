import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:scanner/src/features/files/data/model/file/file.dart';

import '../../../../core/hive/hive_boxes.dart';

abstract class FileSorceLocalService {
  Future<List<FileModel>> getData();

  Future<void> saveData(FileModel data);
}

class FileSorceLocalServiceImpl implements FileSorceLocalService {
  @override
  Future<List<FileModel>> getData() async {
    try {
      final files = HiveBoxes.fileBox.values.toList();

      log("Files: ${files.length}");

      return files;
    } catch (e) {
      debugPrint(e.toString());
      return [];
    }
  }

  @override
  Future<void> saveData(FileModel data) async {
    try {
      log("Data: Name: ${data.name}");
      await HiveBoxes.fileBox.add(data);
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
