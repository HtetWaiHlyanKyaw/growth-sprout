import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:growth_sprout_e_learning_app/data/mock_repo.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/Course/course_repo.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/mock_domain_repo.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final CourseRepo _courseRepo;
  HomeCubit(this._courseRepo) : super(HomeInitial());

  Future<void> getAllCourses() async {
    try {
      emit(HomeLoading());
      final courses = await _courseRepo.fetchAllCourses();
      emit(HomeSuccess(courses));
    } catch (e) {
      emit(HomeFail(e.toString()));
    }
  }
}
