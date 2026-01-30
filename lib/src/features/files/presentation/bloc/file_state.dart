part of 'file_bloc.dart';

@immutable
sealed class FileState {
  final List<FileEntity> files;

  const FileState({required this.files});

  FileState copyWith({List<FileEntity>? files});
}

final class FileInitial extends FileState {
  const FileInitial({super.files = const []});

  @override
  FileState copyWith({List<FileEntity>? files}) =>
      FileInitial(files: files ?? this.files);
}
