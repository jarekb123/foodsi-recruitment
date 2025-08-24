import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodsi_recruitment/data/products_repository.dart';
import 'package:foodsi_recruitment/features/marketplace/marketplace_cubit.dart';
import 'package:go_router/go_router.dart';

class MarketplacePage extends StatelessWidget {
  const MarketplacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MarketplaceCubit(ProductsRepository())..load(),
      child: Scaffold(
        appBar: AppBar(title: Text('Marketplace')),
        body: ProductsListView(),
      ),
    );
  }
}

class ProductsListView extends StatelessWidget {
  const ProductsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<MarketplaceCubit>().state;

    return ListView.builder(
      itemCount: state.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(state[index].name),
          trailing: Text(state[index].price.toStringAsFixed(2)),
          onTap: () => context.push('/product/${state[index].id}'),
        );
      },
    );
  }
}
