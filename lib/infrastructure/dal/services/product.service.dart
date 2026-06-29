import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class ProductService extends GetxService {
  Future<List<String>> getCategories() async {
    return ["Kopi", "Teh", "Camilan", "Makanan Utama"];
  }

  Future<List<Product>> getProducts() async {
    return [
      Product.mock(id: "1", name: "Espresso", price: 20000, category: "Kopi"),
      Product.mock(id: "2", name: "Cappuccino", price: 25000, category: "Kopi"),
      Product.mock(id: "3", name: "Latte", price: 28000, category: "Kopi"),
      Product.mock(id: "4", name: "Americano", price: 22000, category: "Kopi"),
      Product.mock(
        id: "5",
        name: "Es Teh Manis",
        price: 12000,
        category: "Teh",
      ),
      Product.mock(
        id: "6",
        name: "Croissant Cokelat",
        price: 18000,
        category: "Camilan",
      ),
    ];
  }
}
