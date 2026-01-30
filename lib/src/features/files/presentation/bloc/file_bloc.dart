import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_doc_scanner/flutter_doc_scanner.dart';
import 'package:path/path.dart';

import '../../../../init.dart';
import '../../../../injector.dart';
import '../../domain/entity/file.dart';
import '../../domain/repository/file.dart';

part 'file_event.dart';

part 'file_state.dart';

class FileBloc extends Bloc<FileEvent, FileState> {
  final FileRepository _fileRepository;

  FileBloc(this._fileRepository) : super(FileInitial()) {
    on<FileDataGet>((event, emit) {
      _fileRepository.getData().then((value) {
        emit(state.copyWith(files: value));
      });
    });

    on<ScanFileAndSave>((event, emit) async {
      try {
        // Get scanned documents
        final scannedDocuments = await FlutterDocScanner().getScanDocuments(page: 3);

        if (scannedDocuments == null || scannedDocuments["pdfUri"] == null) {
          log("No scanned documents received");
          return;
        }

        log("Scanned documents received: $scannedDocuments");

        // Extract the file path from URI (remove file:// scheme if present)
        String pdfUri = scannedDocuments["pdfUri"].toString();
        if (pdfUri.startsWith('file://')) {
          pdfUri = pdfUri.replaceFirst('file://', '');
        }

        // Check if the source file exists
        final sourceFile = File(pdfUri);
        if (!await sourceFile.exists()) {
          log("Source PDF file does not exist at path: $pdfUri");
          // You might want to emit an error state here
          return;
        }

        final time = DateTime.now();
        final timestamp = time.millisecondsSinceEpoch;

        // Create destination file path
        final destinationPath = join(sl<AppDir>().files.path, "scanner_$timestamp.pdf");
        final destinationFile = File(destinationPath);

        // Copy the file immediately before it gets cleaned up
        await sourceFile.copy(destinationFile.path);

        log("PDF copied from: $pdfUri to: ${destinationFile.path}");

        // Verify the copied file exists and has content
        if (await destinationFile.exists()) {
          final fileSize = await destinationFile.length();
          log("Copied file size: $fileSize bytes");

          await _fileRepository.saveData(
            FileEntity(
              id: state.files.length + 1,
              name: basename(destinationFile.path),
              creatingDateTime: time.toString(),
              filePath: destinationFile.path,
            ),
          );
        } else {
          log("Failed to copy PDF file");
        }

      } on PlatformException catch (e) {
        log("PlatformException during scanning: ${e.message}");
      } catch (e) {
        log("Unexpected error during scanning: $e");
      } finally {
        // Refresh file list
        add(FileDataGet());
      }
    });
  }
}
