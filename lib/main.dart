import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scanner/src/features/files/presentation/bloc/file_bloc.dart';
import 'package:scanner/src/features/files/presentation/view/file_list_page.dart';
import 'package:scanner/src/init.dart';
import 'package:scanner/src/injector.dart';

void main() async {
  await Initializer.init();
  runApp(const ScannerApp());
}

class ScannerApp extends StatelessWidget {
  const ScannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => sl<FileBloc>())],
      child: MaterialApp(title: "Scanner", home: FileListPage()),
    );
  }
}
