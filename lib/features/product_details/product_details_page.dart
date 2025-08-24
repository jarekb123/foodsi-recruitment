import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodsi_recruitment/data/products_models.dart';
import 'package:foodsi_recruitment/data/products_repository.dart';
import 'package:foodsi_recruitment/features/buy_item/buy_item_bottom_sheet.dart';
import 'package:foodsi_recruitment/features/product_details/product_details_cubit.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              ProductDetailsCubit(ProductsRepository(), id: id)..load(),
      child: Scaffold(
        appBar: AppBar(title: Text('Product $id')),
        body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
          builder: (context, state) {
            return switch (state) {
              final LoadingProduct _ => Center(
                child: CircularProgressIndicator(),
              ),
              final LoadedProduct state => _Body(product: state.product),
            };
          },
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text('Product ID: ${product.id}'),
          Text('Product name: ${product.name}'),
          Text('Items left: ${product.itemsLeft}'),
          ElevatedButton(
            onPressed: () {
              showBottomSheet(
                context: context,
                builder: (_) => BuyItemBottomSheet(product: product),
              );
            },
            child: Text('BUY'),
          ),
        ],
      ),
    );
  }
}
