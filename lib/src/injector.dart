import 'package:get_it/get_it.dart';
import 'package:scanner/src/features/files/data/source/file_sorce.dart';

import 'features/files/data/repository/file.dart';
import 'features/files/domain/repository/file.dart';
import 'features/files/presentation/bloc/file_bloc.dart';
import 'init.dart';

final sl = GetIt.instance;

void initializeDependencies() {
  sl.registerSingleton<AppDir>(AppDir());

  sl.registerSingleton<FileSorceLocalService>(FileSorceLocalServiceImpl());

  sl.registerFactory<FileRepository>(() => FileRepoImpl(sl()));

  sl.registerFactory<FileBloc>(() => FileBloc(sl()));
}
