part of 'scan_bloc.dart';

sealed class ScanBlocEvent {
  const ScanBlocEvent();
}

class ScanInitialize extends ScanBlocEvent {}
class ScanDispose extends ScanBlocEvent {}
class ScanSubscription extends ScanBlocEvent {}
class ScanStorageSubscription extends ScanBlocEvent {}
class ScanStorageFetch extends ScanBlocEvent {}
class ScanStorageUpdateClaimed extends ScanBlocEvent {
  final ScanRecord record;
  ScanStorageUpdateClaimed({required this.record});
}