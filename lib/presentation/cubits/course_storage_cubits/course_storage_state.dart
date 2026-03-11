part of 'course_storage_cubit.dart';

sealed class CourseStorageState extends Equatable {
  const CourseStorageState();
}

final class CourseStorageInitial extends CourseStorageState {
  @override
  List<Object> get props => [];
}

class CourseStorageLoading extends CourseStorageState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class CourseStorageSuccess extends CourseStorageState {
  final List<Course>? courses;
  const CourseStorageSuccess(this.courses);

  @override
  List<Object?> get props => [courses];
}

final class CourseStorageFail extends CourseStorageState {
  final String error;

  const CourseStorageFail(this.error);

  @override
  List<Object?> get props => [error];
}
