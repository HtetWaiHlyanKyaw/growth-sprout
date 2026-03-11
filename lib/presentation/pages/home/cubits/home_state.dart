part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  const HomeState();
}

final class HomeInitial extends HomeState {
  @override
  List<Object> get props => [];
}

class HomeLoading extends HomeState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class HomeSuccess extends HomeState {
  final List<Course>? courses;

  const HomeSuccess(this.courses);
  @override
  // TODO: implement props
  List<Object?> get props => [courses];
}

class HomeFail extends HomeState {
  final String e;

  const HomeFail(this.e);
  @override
  // TODO: implement props
  List<Object?> get props => [e];
}
