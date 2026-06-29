import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/presentation/admin/recipes/controllers/recipe.controller.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:intl/intl.dart';

class RecipeListScreen extends GetView<RecipeController> {
  const RecipeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: POSColors.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(child: Obx(() => _buildRecipeList())),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: POSColors.primaryGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.restaurant_menu,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Recipe Management',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: POSColors.textPrimary,
                  ),
                ),
                Obx(
                  () => Text(
                    '${controller.recipes.length} resep',
                    style: const TextStyle(
                      fontSize: 14,
                      color: POSColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecipeList() {
    if (controller.recipes.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant_menu, size: 80, color: POSColors.textSubtle),
            const SizedBox(height: 16),
            const Text(
              'Belum ada resep',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: POSColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: controller.recipes.length,
      itemBuilder: (context, index) {
        final recipe = controller.recipes[index];
        return _buildRecipeCard(recipe);
      },
    );
  }

  Widget _buildRecipeCard(Recipe recipe) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: PressableScale(
        onTap: () => controller.selectRecipe(recipe),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: POSColors.softShadow,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: POSColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.restaurant,
                      color: POSColors.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipe.productName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: POSColors.textPrimary,
                          ),
                        ),
                        if (recipe.instructions != null)
                          Text(
                            recipe.instructions!,
                            style: const TextStyle(
                              fontSize: 14,
                              color: POSColors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                  if (recipe.preparationTime != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: POSColors.warning.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.timer,
                            size: 16,
                            color: POSColors.warning,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${recipe.preparationTime!.toInt()} min',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: POSColors.warning,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 12),
              const Text(
                'Bahan-bahan:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: POSColors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              ...recipe.ingredients.map(
                (ingredient) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: POSColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${ingredient.ingredientName} - ${ingredient.quantity} ${ingredient.unit}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: POSColors.textPrimary,
                          ),
                        ),
                      ),
                      Text(
                        formatter.format(ingredient.cost),
                        style: const TextStyle(
                          fontSize: 12,
                          color: POSColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Biaya',
                          style: TextStyle(
                            fontSize: 12,
                            color: POSColors.textSecondary,
                          ),
                        ),
                        Text(
                          formatter.format(recipe.totalCost),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: POSColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Biaya per Unit',
                          style: TextStyle(
                            fontSize: 12,
                            color: POSColors.textSecondary,
                          ),
                        ),
                        Text(
                          formatter.format(recipe.costPerUnit),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: POSColors.success,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Hasil',
                          style: TextStyle(
                            fontSize: 12,
                            color: POSColors.textSecondary,
                          ),
                        ),
                        Text(
                          '${recipe.yield} porsi',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: POSColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
