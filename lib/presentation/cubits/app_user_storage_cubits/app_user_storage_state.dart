part of 'app_user_storage_cubit.dart';

sealed class AppUserStorageState extends Equatable {
  const AppUserStorageState();
}

final class AppUserStorageInitial extends AppUserStorageState {
  @override
  List<Object> get props => [];
}

class AppUserStorageLoading extends AppUserStorageState {
  @override
  List<Object?> get props => [];
}

class AppUserStorageSuccess extends AppUserStorageState {
  final Map<String, bool> userPreferences;

  const AppUserStorageSuccess(this.userPreferences);
  @override
  List<Object?> get props => [userPreferences];
}

class AppUserStorageFail extends AppUserStorageState {
  final String error;

  const AppUserStorageFail(this.error);
  @override
  List<Object?> get props => [error];
}
