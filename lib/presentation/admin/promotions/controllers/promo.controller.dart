import 'package:get/get.dart';
import 'package:dwior/domain/core/models/main.models.dart';

class PromoController extends GetxController {
  final promos = <Promo>[].obs;
  final filteredPromos = <Promo>[].obs;
  final searchQuery = ''.obs;
  final showActiveOnly = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadPromos();
  }

  void loadPromos() {
    // Mock data - in production, load from Hive or API
    promos.value = [
      Promo(
        id: '1',
        name: 'Diskon Weekend 20%',
        description: 'Diskon 20% untuk semua menu setiap weekend',
        type: PromoType.percentage,
        value: 20,
        startDate: DateTime.now().subtract(const Duration(days: 7)),
        endDate: DateTime.now().add(const Duration(days: 30)),
        minimumPurchase: 50000,
        isActive: true,
        currentUsage: 45,
        maxUsage: 100,
      ),
      Promo(
        id: '2',
        name: 'Beli 2 Gratis 1 Kopi',
        description: 'Beli 2 kopi gratis 1 kopi (yang termurah)',
        type: PromoType.buyOneGetOne,
        value: 0,
        startDate: DateTime.now(),
        endDate: DateTime.now().add(const Duration(days: 14)),
        applicableCategories: ['Kopi'],
        isActive: true,
        currentUsage: 12,
      ),
      Promo(
        id: '3',
        name: 'Happy Hour 15%',
        description: 'Diskon 15% jam 14:00-16:00',
        type: PromoType.happyHour,
        value: 15,
        startDate: DateTime.now(),
        endDate: DateTime.now().add(const Duration(days: 60)),
        isActive: false,
        currentUsage: 0,
      ),
    ];

    filterPromos();
  }

  void filterPromos() {
    var filtered = promos.where((promo) {
      if (showActiveOnly.value && !promo.isActive) return false;
      if (searchQuery.value.isNotEmpty) {
        return promo.name.toLowerCase().contains(
          searchQuery.value.toLowerCase(),
        );
      }
      return true;
    }).toList();

    filteredPromos.value = filtered;
  }

  void togglePromoStatus(Promo promo) {
    promo.isActive = !promo.isActive;
    promos.refresh();
    filterPromos();
  }

  void deletePromo(Promo promo) {
    promos.remove(promo);
    filterPromos();
  }

  void savePromo(Promo promo) {
    final index = promos.indexWhere((p) => p.id == promo.id);
    if (index >= 0) {
      promos[index] = promo;
    } else {
      promos.add(promo);
    }
    filterPromos();
  }
}
