part of 'lesson_cubit.dart';

sealed class LessonState extends Equatable {
  const LessonState();
}

final class LessonInitial extends LessonState {
  @override
  List<Object> get props => [];
}

class LessonLoading extends LessonState {
  @override
  List<Object?> get props => [];
}

class LessonSuccess extends LessonState {
  final Course course;
  const LessonSuccess(this.course);
  @override
  List<Object?> get props => [course];
}

class LessonEnrolledSuccess extends LessonState {
  final bool status;
  const LessonEnrolledSuccess(this.status);
  @override
  List<Object?> get props => [status];
}

class LessonFail extends LessonState {
  final String error;
  const LessonFail(this.error);
  @override
  // TODO: implement props
  List<Object?> get props => [error];
}
