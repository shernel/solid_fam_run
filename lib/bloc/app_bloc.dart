import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solid_fam_run/services/repositories/scan_storage_repository.dart';

part 'app_bloc_event.dart';
part 'app_bloc_state.dart';

class AppBloc extends Bloc<AppBlocEvent, AppBlocState> {
  final ScanStorageRepository _scanStorageRepository;

  AppBloc({
    required ScanStorageRepository scanStorageRepository,
  }) : _scanStorageRepository = scanStorageRepository,
       super(AppBlocState()) {
    on<AppInitialized>(_onAppInitialized);
  }

  Future<void> _onAppInitialized(
    AppInitialized event,
    Emitter<AppBlocState> emit,
  ) async {
    
  }
}