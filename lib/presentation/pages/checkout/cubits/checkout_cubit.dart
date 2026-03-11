import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/Course/course_repo.dart';

part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  final CourseRepo courseRepo;
  CheckoutCubit(this.courseRepo) : super(CheckoutInitial());

  Future<void> addEnrolledCourse(Course course) async {
    try {
      emit(CheckoutLoading());
      await courseRepo.addEnrolledCourse(course);
      emit(CheckoutSuccess());
    } catch (e) {
      emit(CheckoutFail(e.toString()));
    }
  }
}
