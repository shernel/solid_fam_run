import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solid_fam_run/services/models/models.dart';
import 'package:solid_fam_run/services/repositories/scan_repository.dart';
import 'package:solid_fam_run/services/repositories/scan_storage_repository.dart';

part 'scan_bloc_event.dart';
part 'scan_bloc_state.dart';

class ScanBloc extends Bloc<ScanBlocEvent, ScanBlocState> {
  final ScanRepository _scanRepository;
  final ScanStorageRepository _scanStorageRepository;

  ScanBloc({
    required ScanRepository scanRepository,
    required ScanStorageRepository scanStorageRepository,
  }) : _scanRepository = scanRepository,
       _scanStorageRepository = scanStorageRepository,
       super(ScanInitState()) {
    on<ScanInitialize>(_scanInitialize);
    on<ScanDispose>(_scanDispose);
    on<ScanStorageFetch>(_scanStorageFetch);
    on<ScanSubscription>(_scanSubscription);
    on<ScanStorageSubscription>(_scanStorageSubscription);
    on<ScanStorageUpdateClaimed>(_scanStorageUpdateClaimed);
  }

  Future<void> _scanInitialize(
    ScanInitialize event,
    Emitter<ScanBlocState> emit,
  ) async {
    add(ScanSubscription());
    add(ScanStorageSubscription());

    emit(ScanInitState());
  }

  Future<void> _scanSubscription(
    ScanSubscription event,
    Emitter<ScanBlocState> emit,
  ) async {
    await _scanRepository.startReceiver();
    return await emit.onEach(
      _scanRepository.stream,
      onData: (ScanResult result) {
        emit(ScanResultState(value: result.barcode));
      },
    );
  }

  Future<void> _scanStorageSubscription(
    ScanStorageSubscription event,
    Emitter<ScanBlocState> emit,
  ) {
    return emit.onEach(
      _scanStorageRepository.stream,
      onData: (ScanChangeMessage message) {
        if (message.action == 'claimed') {
          add(ScanStorageFetch());
          emit(ScanRecordsSuccessState(record: message.data as ScanRecord));
        }
      },
    );
  }

  Future<void> _scanDispose(ScanDispose event, emit) async {
    await _scanRepository.stopReceiver();
  }

  Future<void> _scanStorageUpdateClaimed(ScanStorageUpdateClaimed event, emit) async {
    await _scanStorageRepository.setToClaimed(event.record);
  }

  Future<void> _scanStorageFetch(ScanStorageFetch event, emit) async {
    final result = await _scanStorageRepository.getScanRecords(limit: 50);
    emit(ScanRecordsState(records: result));
  }
}
