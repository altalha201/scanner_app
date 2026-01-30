import 'package:hive_ce/hive_ce.dart';
import 'package:scanner/src/core/hive/hive_boxes.dart';

import '../../../domain/entity/file.dart';

part 'file.g.dart';

@HiveType(typeId: HiveIdentifier.fileBox)
class FileModel extends HiveObject {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? name;

  @HiveField(2)
  final String? creatingDateTime;

  @HiveField(3)
  final String? filePath;

  FileModel({this.id, this.name, this.creatingDateTime, this.filePath});

  factory FileModel.fromEntity(FileEntity entity) {
    return FileModel(
      id: entity.id,
      name: entity.name,
      creatingDateTime: entity.creatingDateTime,
      filePath: entity.filePath,
    );
  }

  factory FileModel.fromJson(Map<String, dynamic> json) {
    return FileModel(
      id: json['id'],
      name: json['name'],
      creatingDateTime: json['creatingDateTime'],
      filePath: json['filePath'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'creatingDateTime': creatingDateTime,
    'filePath': filePath,
  };

  FileEntity toEntity() => FileEntity(
    id: id,
    name: name,
    creatingDateTime: creatingDateTime,
    filePath: filePath,
  );
}
