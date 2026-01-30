import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_filex/open_filex.dart';
import 'package:scanner/src/features/files/domain/entity/file.dart';

import '../bloc/file_bloc.dart';

class FileListPage extends StatefulWidget {
  const FileListPage({super.key});

  @override
  State<FileListPage> createState() => _FileListPageState();
}

class _FileListPageState extends State<FileListPage> {
  @override
  void initState() {
    super.initState();

    context.read<FileBloc>().add(FileDataGet());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scanner"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<FileBloc, FileState>(
        builder: (context, state) {
          return Column(
            spacing: 12,
            children: [
              Container(
                height: 50,
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                margin: EdgeInsets.all(12).copyWith(bottom: 0),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  spacing: 12,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total Documents: ",
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 14,
                        color: Colors.green.shade800,
                      ),
                    ),
                    Text(
                      state.files.length.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: state.files.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.all(12).copyWith(top: 0),
                  itemBuilder: (ctx, index) =>
                      FileCard(fileEnt: state.files[index]),
                  separatorBuilder: (ctx, index) => SizedBox(height: 12),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<FileBloc>().add(ScanFileAndSave());
        },
        backgroundColor: Colors.green.shade100,
        foregroundColor: Colors.green.shade800,
        child: Icon(Icons.add),
      ),
    );
  }
}

class FileCard extends StatelessWidget {
  const FileCard({super.key, required this.fileEnt});

  final FileEntity fileEnt;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final file = File(fileEnt.filePath ?? "");
        if (!file.existsSync()) {
          debugPrint("PDF file not found");
          return;
        }

        // Use open_filex - handles FileProvider automatically
        final result = await OpenFilex.open(file.path);

        if (result.type != ResultType.done) {
          log("Could not open PDF: ${result.message}");
          // Optionally show a snackbar to user
        }
      },
      child: Container(
        width: double.infinity,
        padding: EdgeInsetsGeometry.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.2),
              spreadRadius: 5,
              blurRadius: 7,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              fileEnt.name ?? "Unavailable file name",
              textAlign: TextAlign.start,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              fileEnt.creatingDateTime ?? "Unavailable file date",
              textAlign: TextAlign.start,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
