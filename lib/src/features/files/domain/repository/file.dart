import 'package:scanner/src/features/files/domain/entity/file.dart';

abstract class FileRepository {
  Future<List<FileEntity>> getData();

  Future<void> saveData(FileEntity data);
}