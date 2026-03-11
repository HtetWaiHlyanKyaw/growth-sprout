part of 'checkout_cubit.dart';

sealed class CheckoutState extends Equatable {
  const CheckoutState();
}

final class CheckoutInitial extends CheckoutState {
  @override
  List<Object> get props => [];
}

final class CheckoutLoading extends CheckoutState {
  @override
  List<Object> get props => [];
}

final class CheckoutSuccess extends CheckoutState {
  @override
  List<Object> get props => [];
}

final class CheckoutFail extends CheckoutState {
  final String error;
  CheckoutFail(this.error);

  @override
  List<Object> get props => [error];
}
