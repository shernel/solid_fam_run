part of 'scan_bloc.dart';

abstract class ScanBlocState {}

class ScanInitState extends ScanBlocState {}

class ScanResultState extends ScanBlocState {
  final String value;
  ScanResultState({required this.value});
  ScanResultState copyWith({String? value}) {
    return ScanResultState(value: value ?? this.value);
  }
}

class ScanRecordsState extends ScanBlocState {
  final List<ScanRecord> records;
  ScanRecordsState({required this.records});
  ScanRecordsState copyWith({List<ScanRecord>? records}) {
    return ScanRecordsState(records: records ?? this.records);
  }
}

class ScanRecordsSuccessState extends ScanBlocState {
  final ScanRecord record;
  ScanRecordsSuccessState({required this.record});
  ScanRecordsSuccessState copyWith({ScanRecord? record}) {
    return ScanRecordsSuccessState(record: record ?? this.record);
  }
}
