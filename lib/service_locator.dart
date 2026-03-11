import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';
import 'package:growth_sprout_e_learning_app/data/app_user/app_user_storage_service.dart';
import 'package:growth_sprout_e_learning_app/data/course/course_storage_service.dart';
import 'package:growth_sprout_e_learning_app/data/course/firestore_course_repo.dart';
import 'package:growth_sprout_e_learning_app/data/mock_repo.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/Course/course_repo.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/data/firebase_auth_repo.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/domain/repos/auth_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final sl = GetIt.instance;

void setUpServiceLocator() {
  sl.registerLazySingleton<AppUserStorageService>(
    () => AppUserStorageService(),
  );
  sl.registerLazySingleton<CourseStorageService>(() => CourseStorageService());
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  sl.registerLazySingleton<MockRepo>(() => MockRepo());
  sl.registerLazySingleton<FirestoreCourseRepo>(() => FirestoreCourseRepo());
}
