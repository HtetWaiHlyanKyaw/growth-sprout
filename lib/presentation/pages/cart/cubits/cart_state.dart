part of 'cart_cubit.dart';

sealed class CartState extends Equatable {
  const CartState();
}

final class CartInitial extends CartState {
  @override
  List<Object> get props => [];
}

class CartLoading extends CartState {
  @override
  List<Object?> get props => [];
}

class CartSuccess extends CartState {
  final List<Course>? courses;

  const CartSuccess(this.courses);
  @override
  List<Object?> get props => [courses];
}

class CartFail extends CartState {
  final String error;

  const CartFail(this.error);
  @override
  List<Object?> get props => [error];
}
