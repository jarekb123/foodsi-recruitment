import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodsi_recruitment/data/products_models.dart';
import 'package:foodsi_recruitment/data/products_repository.dart';

sealed class ProductDetailsState {}

class LoadingProduct extends ProductDetailsState {}

class LoadedProduct extends ProductDetailsState {
  final Product product;

  LoadedProduct({required this.product});
}

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this._repository, {required this.id})
    : super(LoadingProduct());

  final ProductsRepository _repository;
  final String id;

  Future<void> load() async {
    emit(LoadedProduct(product: await _repository.getProduct(id)));
  }
}
