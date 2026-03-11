part of 'course_detail_cubit.dart';

sealed class CourseDetailState extends Equatable {
  const CourseDetailState();
}

final class CourseDetailInitial extends CourseDetailState {
  @override
  List<Object> get props => [];
}

class CourseDetailLoading extends CourseDetailState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class CourseDetailSuccess extends CourseDetailState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
