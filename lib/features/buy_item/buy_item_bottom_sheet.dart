import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodsi_recruitment/data/products_models.dart';
import 'package:foodsi_recruitment/data/products_repository.dart';
import 'package:foodsi_recruitment/features/buy_item/buy_item_cubit.dart';

class BuyItemBottomSheet extends StatelessWidget {
  const BuyItemBottomSheet({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BuyItemCubit(ProductsRepository(), id: product.id),
      child: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Price: ${product.price}'),
            ElevatedButton(
              onPressed: () => context.read<BuyItemCubit>().buy(),
              child: Text('Buy'),
            ),
          ],
        ),
      ),
    );
  }
}
