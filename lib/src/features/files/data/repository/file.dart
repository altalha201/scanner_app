import 'package:scanner/src/features/files/domain/entity/file.dart';
import 'package:scanner/src/features/files/domain/repository/file.dart';

import '../model/file/file.dart';
import '../source/file_sorce.dart';

class FileRepoImpl implements FileRepository {
  final FileSorceLocalService _fileSorceLocalService;

  FileRepoImpl(this._fileSorceLocalService);

  @override
  Future<List<FileEntity>> getData() => _fileSorceLocalService.getData().then(
    (value) => value.map((e) => e.toEntity()).toList(),
  );

  @override
  Future<void> saveData(FileEntity data) =>
      _fileSorceLocalService.saveData(FileModel.fromEntity(data));
}
