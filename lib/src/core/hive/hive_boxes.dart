import 'package:hive_ce/hive.dart';
import 'package:scanner/src/features/files/data/model/file/file.dart';

class HiveBoxes {
  static Box<FileModel> fileBox = Hive.box<FileModel>("file_box");
}

class HiveIdentifier {
  static const boxName = 'scanner_box_container';

  static const fileBox = 1;
}