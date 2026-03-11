import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/Course/course_repo.dart';
part 'my_learning_state.dart';

class MyLearningCubit extends Cubit<MyLearningState> {
  // final MockDomainRepo _mockDomainRepo;
  final CourseRepo _courseRepo;

  MyLearningCubit(this._courseRepo) : super(MyLearningInitial());

  Future<void> getEnrolledCourses() async {
    try {
      emit(MyLearningLoading());
      final courses = await _courseRepo.getEnrolledCourses();
      emit(MyLearningSuccess(courses));
    } catch (e) {
      emit(MyLearningFail(e.toString()));
    }
  }

  Future<void> getCompletedCourses() async {
    try {
      emit(MyLearningLoading());
      final courses = await _courseRepo.getCompletedCourses();
      emit(MyLearningSuccess(courses));
    } catch (e) {
      emit(MyLearningFail(e.toString()));
    }
  }
}
