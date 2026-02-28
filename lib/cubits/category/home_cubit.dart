import 'package:bloc/bloc.dart';
import 'package:laffyu_app/data/services/category_services.dart';
import 'package:meta/meta.dart';

import '../../data/model/categories_model.dart';

part 'category_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
  final CategoryServices _categoryServices = CategoryServices();

  Future<void> fetchcategorys() async {
    emit(HomeLoading());
    try {
      final categories = await _categoryServices.getCategories();
      emit(HomeSuccsess(categories: categories));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
