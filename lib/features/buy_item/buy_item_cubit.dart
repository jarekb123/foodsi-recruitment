import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodsi_recruitment/data/products_repository.dart';

sealed class BuyItemState {}

class InitialState extends BuyItemState {}

class LoadingState extends BuyItemState {}

class SuccessState extends BuyItemState {}

class BuyItemCubit extends Cubit<BuyItemState> {
  BuyItemCubit(this._repository, {required this.id}) : super(InitialState());

  final ProductsRepository _repository;
  final String id;

  Future<void> buy() async {
    emit(LoadingState());

    await _repository.buyProduct(id);

    emit(SuccessState());
  }
}
