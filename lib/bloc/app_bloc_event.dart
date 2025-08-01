part of 'app_bloc.dart';

sealed class AppBlocEvent {
  const AppBlocEvent();
}
final class AppInitialized extends AppBlocEvent {}