import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/enrolled_course.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/Course/course_repo.dart';

part 'lesson_state.dart';

class LessonCubit extends Cubit<LessonState> {
  final CourseRepo _courseRepo;

  LessonCubit(this._courseRepo) : super(LessonInitial());

  Future<void> getCourseFromEnrolledCourse(
    EnrolledCourse enrolledCourse,
  ) async {
    try {
      emit(LessonLoading());
      final course = await _courseRepo.getCourseFromEnrolledCourse(
        enrolledCourse,
      );
      emit(LessonSuccess(course));
    } catch (e) {
      emit(LessonFail(e.toString()));
    }
  }

  Future<void> isCourseEnrolled(Course course) async {
    try {
      emit(LessonLoading());
      final status = await _courseRepo.isEnrolledCourse(course);
      emit(LessonEnrolledSuccess(status));
    } catch (e) {
      emit(LessonFail(e.toString()));
    }
  }
}
