part of 'file_bloc.dart';

@immutable
sealed class FileEvent {}

final class FileDataGet extends FileEvent {}

final class ScanFileAndSave extends FileEvent {}
