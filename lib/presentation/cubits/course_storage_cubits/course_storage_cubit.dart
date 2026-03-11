import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:growth_sprout_e_learning_app/data/course/course_storage_service.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/mock_domain_repo.dart';
import '../../../domain/entity/course.dart';
part 'course_storage_state.dart';

class CourseStorageCubit extends Cubit<CourseStorageState> {
  final MockDomainRepo repo;
  final CourseStorageService storage;
  final String userId;
  final CourseStorageType type;
  CourseStorageCubit(this.repo, this.storage, this.userId, this.type)
    : super(CourseStorageInitial()) {
    getAllCourses();
  }

  Future<void> getAllCourses() async {
    try {
      emit(CourseStorageLoading());
      final ids = await storage.getCourseIds(userId, type);
      final courses = await repo.getCourseListByIds(ids);

      emit(CourseStorageSuccess(courses));
    } catch (e) {
      emit(CourseStorageFail(e.toString()));
    }
  }

  Future<void> addCourse(String courseId) async {
    try {
      emit(CourseStorageLoading());
      await storage.addCourseId(userId, type, courseId);
      await getAllCourses();
      final ids = await storage.getCourseIds(userId, type);
      final courses = await repo.getCourseListByIds(ids);
      emit(CourseStorageSuccess(courses));
    } catch (e) {
      emit(CourseStorageFail(e.toString()));
    }
  }

  Future<void> removeCourse(String courseId) async {
    try {
      emit(CourseStorageLoading());
      await storage.removeCourseId(userId, type, courseId);
      await getAllCourses();
      final ids = await storage.getCourseIds(userId, type);
      final courses = await repo.getCourseListByIds(ids);
      emit(CourseStorageSuccess(courses));
    } catch (e) {
      emit(CourseStorageFail(e.toString()));
    }
  }

  Future<void> clearCourses() async {
    try {
      emit(CourseStorageLoading());
      await storage.clear(userId, type);
      emit(CourseStorageSuccess([]));
    } catch (e) {
      emit(CourseStorageFail(e.toString()));
    }
  }
  //
  // Future<void> doesCourseExist(String courseId) async {
  //   try {
  //     emit(CourseStorageLoading());
  //     await storage.doesCourseIdExist(userId, type, courseId);
  //     emit(CourseStorageSuccess([]));
  //   } catch (e) {
  //     emit(CourseStorageFail(e.toString()));
  //   }
  // }

  bool isCourseAdded(String courseId) {
    final currentState = state;
    if (currentState is CourseStorageSuccess) {
      if (currentState.courses != null) {
        return currentState.courses!.any((course) => course.id == courseId);
      }
      return false;
    }
    return false;
  }
}
