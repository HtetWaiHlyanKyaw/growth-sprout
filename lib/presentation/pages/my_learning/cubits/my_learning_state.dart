part of 'my_learning_cubit.dart';

sealed class MyLearningState extends Equatable {
  const MyLearningState();
}

final class MyLearningInitial extends MyLearningState {
  @override
  List<Object> get props => [];
}

class MyLearningLoading extends MyLearningState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class MyLearningSuccess extends MyLearningState {
  final List<dynamic>? courses;

  const MyLearningSuccess(this.courses);

  @override
  // TODO: implement props
  List<Object?> get props => [courses];
}

class MyLearningFail extends MyLearningState {
  final String error;

  const MyLearningFail(this.error);
  @override
  // TODO: implement props
  List<Object?> get props => [error];
}
