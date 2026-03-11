// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import 'package:growth_sprout_e_learning_app/data/app_user/app_user_storage_service.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// part 'app_user_storage_state.dart';
//
// class AppUserStorageCubit extends Cubit<AppUserStorageState> {
//   final AppUserStorageService storage;
//   final String userId;
//   AppUserStorageCubit(this.storage, this.userId)
//     : super(AppUserStorageInitial()) {
//     getUserPreferences();
//   }
//
//   Future<void> getUserPreferences() async {
//     try {
//       emit(AppUserStorageLoading());
//       final userPreferences = await storage.getUserPreferences(userId);
//       emit(AppUserStorageSuccess(userPreferences));
//     } catch (e) {
//       emit(AppUserStorageFail(e.toString()));
//     }
//   }
//
//   Future<void> saveUserPreferences(
//     bool notifications,
//     bool darkMode,
//     bool downloadWithWifi,
//   ) async {
//     try {
//       emit(AppUserStorageLoading());
//       await storage.saveUserPreferences(
//         userId,
//         notifications,
//         darkMode,
//         downloadWithWifi,
//       );
//       emit(AppUserStorageSuccess({}));
//     } catch (e) {
//       emit(AppUserStorageFail(e.toString()));
//     }
//   }
// }

// app_user_storage_cubit.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:growth_sprout_e_learning_app/data/app_user/app_user_storage_service.dart';

part 'app_user_storage_state.dart';

class AppUserStorageCubit extends Cubit<AppUserStorageState> {
  final AppUserStorageService storage;
  final String userId;

  AppUserStorageCubit(this.storage, this.userId)
    : super(AppUserStorageInitial()) {
    getUserPreferences();
  }

  Future<void> getUserPreferences() async {
    try {
      emit(AppUserStorageLoading());
      final userPreferences = await storage.getUserPreferences(userId);
      emit(AppUserStorageSuccess(userPreferences));
    } catch (e) {
      emit(AppUserStorageFail(e.toString()));
    }
  }

  Future<void> saveUserPreferences(
    bool notifications,
    bool darkMode,
    bool downloadWithWifi,
  ) async {
    try {
      emit(AppUserStorageLoading());
      await storage.saveUserPreferences(
        userId,
        notifications,
        darkMode,
        downloadWithWifi,
      );
      // re-fetch saved preferences
      final updated = await storage.getUserPreferences(userId);
      emit(AppUserStorageSuccess(updated));
    } catch (e) {
      emit(AppUserStorageFail(e.toString()));
    }
  }
}
