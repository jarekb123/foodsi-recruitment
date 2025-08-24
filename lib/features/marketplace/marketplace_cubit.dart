import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodsi_recruitment/data/products_models.dart';
import 'package:foodsi_recruitment/data/products_repository.dart';

class MarketplaceCubit extends Cubit<List<Product>> {
  MarketplaceCubit(this._repository) : super([]);

  final ProductsRepository _repository;

  Future<void> load() async {
    final items = await _repository.getProducts(0);
    emit(items);
  }
}
