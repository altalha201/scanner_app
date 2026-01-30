import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:scanner/src/core/hive/hive_boxes.dart';

import 'features/files/data/model/file/file.dart';
import 'injector.dart';

class Initializer {
  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();

    initializeDependencies();

    final dir = await getApplicationDocumentsDirectory();
    sl<AppDir>().root = Directory(join(dir.path, '.scanner'));
    sl<AppDir>().db = Directory(join(sl<AppDir>().root.path, 'db'));
    sl<AppDir>().files = Directory(join(sl<AppDir>().root.path, 'files'));

    if (!sl<AppDir>().root.existsSync()) {
      sl<AppDir>().root.createSync(recursive: true);
    }
    if (!sl<AppDir>().db.existsSync()) {
      sl<AppDir>().db.createSync(recursive: true);
    }
    if (!sl<AppDir>().files.existsSync()) {
      sl<AppDir>().files.createSync(recursive: true);
    }

    await Hive.initFlutter("scanner");

    _registerAdapter();

    await _openBoxes();
  }

  static void _registerAdapter() {
    Hive.registerAdapter(FileModelAdapter());
  }

  static Future<void> _openBoxes() async {
    await Hive.openBox<FileModel>("file_box");
  }
}

class AppDir {
  late Directory db;
  late Directory root;
  late Directory files;

  AppDir();
}
