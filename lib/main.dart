import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solid_fam_run/bloc/app_bloc.dart';
import 'package:solid_fam_run/router.dart';
import 'package:solid_fam_run/services/repositories/scan_storage_repository.dart';
import 'package:solid_fam_run/theme/theme.dart';
import 'package:solid_fam_run/utils/app_variables.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppVariables.init();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final ScanStorageRepository _scanStorageRepository;

  @override
  void initState() {
    super.initState();
    _scanStorageRepository = ScanStorageRepository(
      scanDB: AppVariables.scanDbInstance,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: _scanStorageRepository),
      ],
      child: BlocProvider(
        lazy: false,
        create: (_) => AppBloc(
          scanStorageRepository: _scanStorageRepository,
        )..add(AppInitialized()),
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Simple Fam Run',
          theme: appTheme(),
          routerConfig: router(),
        ),
      ),
    );
  }
}
