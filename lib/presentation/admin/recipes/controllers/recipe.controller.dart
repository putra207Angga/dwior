import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class RecipeController extends GetxController {
  final recipes = <Recipe>[].obs;
  final selectedRecipe = Rxn<Recipe>();

  @override
  void onInit() {
    super.onInit();
    _loadRecipes();
  }

  void _loadRecipes() {
    // Mock data - in production, load from Hive
    recipes.value = [
      Recipe(
        productId: '1',
        productName: 'Nasi Goreng Spesial',
        ingredients: [
          RecipeIngredient(
            ingredientId: '1',
            ingredientName: 'Nasi Putih',
            quantity: 250,
            unit: 'gram',
            costPerUnit: 12,
          ),
          RecipeIngredient(
            ingredientId: '2',
            ingredientName: 'Ayam Fillet',
            quantity: 100,
            unit: 'gram',
            costPerUnit: 80,
          ),
          RecipeIngredient(
            ingredientId: '3',
            ingredientName: 'Telur',
            quantity: 1,
            unit: 'butir',
            costPerUnit: 2500,
          ),
        ],
        yield: 1,
        instructions: 'Tumis bumbu, masukkan nasi, ayam, dan telur. Aduk rata.',
        preparationTime: 15,
      ),
      Recipe(
        productId: '2',
        productName: 'Mie Goreng',
        ingredients: [
          RecipeIngredient(
            ingredientId: '4',
            ingredientName: 'Mie Kuning',
            quantity: 200,
            unit: 'gram',
            costPerUnit: 20,
          ),
          RecipeIngredient(
            ingredientId: '5',
            ingredientName: 'Sayuran Mix',
            quantity: 75,
            unit: 'gram',
            costPerUnit: 40,
          ),
        ],
        yield: 1,
        instructions: 'Rebus mie, tumis dengan sayuran.',
        preparationTime: 10,
      ),
    ];
  }

  void selectRecipe(Recipe recipe) {
    selectedRecipe.value = recipe;
    HapticFeedback.lightImpact();
  }

  void addRecipe(Recipe recipe) {
    recipes.add(recipe);
    HapticFeedback.mediumImpact();
    Get.back();
    Get.snackbar(
      'Berhasil!',
      'Resep berhasil ditambahkan',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void updateRecipe(Recipe recipe) {
    final index = recipes.indexWhere((r) => r.productId == recipe.productId);
    if (index != -1) {
      recipes[index] = recipe;
      recipes.refresh();
      HapticFeedback.mediumImpact();
      Get.back();
      Get.snackbar(
        'Berhasil!',
        'Resep berhasil diupdate',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void deleteRecipe(Recipe recipe) {
    recipes.removeWhere((r) => r.productId == recipe.productId);
    if (selectedRecipe.value?.productId == recipe.productId) {
      selectedRecipe.value = null;
    }
    HapticFeedback.heavyImpact();
    Get.snackbar(
      'Berhasil!',
      'Resep berhasil dihapus',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}
