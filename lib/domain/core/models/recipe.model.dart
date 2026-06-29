import 'package:hive/hive.dart';

part 'recipe.model.g.dart';

@HiveType(typeId: 11)
class Recipe extends HiveObject {
  @HiveField(0)
  final String productId;

  @HiveField(1)
  String productName;

  @HiveField(2)
  List<RecipeIngredient> ingredients;

  @HiveField(3)
  double yield; // How many units this recipe produces

  @HiveField(4)
  String? instructions;

  @HiveField(5)
  double? preparationTime; // in minutes

  Recipe({
    required this.productId,
    required this.productName,
    required this.ingredients,
    this.yield = 1,
    this.instructions,
    this.preparationTime,
  });

  double get totalCost {
    return ingredients.fold(0.0, (sum, ingredient) => sum + ingredient.cost);
  }

  double get costPerUnit {
    return totalCost / yield;
  }

  // Check if all ingredients are available in sufficient quantity
  bool canProduce(int quantity, Map<String, double> availableStock) {
    for (var ingredient in ingredients) {
      final available = availableStock[ingredient.ingredientId] ?? 0;
      final required = ingredient.quantity * quantity;
      if (available < required) return false;
    }
    return true;
  }

  // Deduct ingredients from stock
  Map<String, double> deductIngredients(int quantity) {
    final deductions = <String, double>{};
    for (var ingredient in ingredients) {
      deductions[ingredient.ingredientId] = ingredient.quantity * quantity;
    }
    return deductions;
  }
}

@HiveType(typeId: 12)
class RecipeIngredient extends HiveObject {
  @HiveField(0)
  final String ingredientId;

  @HiveField(1)
  String ingredientName;

  @HiveField(2)
  double quantity;

  @HiveField(3)
  String unit;

  @HiveField(4)
  double costPerUnit;

  RecipeIngredient({
    required this.ingredientId,
    required this.ingredientName,
    required this.quantity,
    required this.unit,
    this.costPerUnit = 0,
  });

  double get cost => quantity * costPerUnit;
}
