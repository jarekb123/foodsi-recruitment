import 'package:foodsi_recruitment/data/products_models.dart';

class ProductsRepository {
  final _products = [
    Product(id: '1', name: 'Cytryny', price: 25.50, itemsLeft: 1),
    Product(id: '2', name: 'Pomarańcze', price: 15.50, itemsLeft: 2),
    Product(id: '3', name: 'Zabawki', price: 25.50, itemsLeft: 3),
    Product(id: '4', name: 'Produkt 4', price: 15.50, itemsLeft: 1),
    Product(id: '5', name: 'Produkt 5', price: 5.50, itemsLeft: 5),
    Product(id: '6', name: 'Produkt 6', price: 35.50, itemsLeft: 1),
    Product(id: '7', name: 'Produkt 7', price: 19.99, itemsLeft: 3),
    Product(id: '8', name: 'Produkt 8', price: 240, itemsLeft: 4),
    Product(id: '9', name: 'Produkt 9', price: 25.50, itemsLeft: 1),
    Product(id: '10', name: 'Produkt 10', price: 15.50, itemsLeft: 2),
    Product(id: '11', name: 'Zabawki', price: 25.50, itemsLeft: 3),
    Product(id: '12', name: 'Produkt 12', price: 15.50, itemsLeft: 1),
    Product(id: '13', name: 'Produkt 13', price: 5.50, itemsLeft: 5),
    Product(id: '14', name: 'Produkt 14', price: 35.50, itemsLeft: 1),
    Product(id: '15', name: 'Produkt 15', price: 19.99, itemsLeft: 3),
    Product(id: '16', name: 'Produkt 16', price: 240, itemsLeft: 4),
  ];

  Future<List<Product>> getProducts(int page) async {
    await Future<void>.delayed(Duration(milliseconds: 400));

    if (page * 10 >= _products.length) {
      return [];
    }

    final currentPage = _products.sublist(page * 10, page * 10 + 10);
    return currentPage;
  }

  Future<Product> getProduct(String id) async {
    return _products.firstWhere((p) => p.id == id);
  }

  Future<void> buyProduct(String productId) async {
    await Future<void>.delayed(Duration(milliseconds: 200));

    final index = _products.indexWhere((p) => p.id == productId);
    if (index == -1) return;
    final product = _products[index];
    if (product.itemsLeft > 1) {
      _products[index] = Product(
        id: product.id,
        name: product.name,
        price: product.price,
        itemsLeft: product.itemsLeft - 1,
      );
    } else {
      _products.removeAt(index);
    }
  }
}
