import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:growth_sprout_e_learning_app/data/mock_repo.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/mock_domain_repo.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final MockDomainRepo _mockDomainRepo;
  CartCubit(this._mockDomainRepo) : super(CartInitial());

  Future<void> getAllCourses() async {
    try {
      emit(CartLoading());
      final courses = await _mockDomainRepo.getAllCourses();
      emit(CartSuccess(courses));
    } catch (e) {
      emit(CartFail(e.toString()));
    }
  }
}
