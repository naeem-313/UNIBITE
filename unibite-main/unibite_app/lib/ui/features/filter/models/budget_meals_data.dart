import '../../../../domain/models/price_band.dart';

class BudgetMealPreview {
  const BudgetMealPreview({
    required this.id,
    required this.name,
    required this.imageAsset,
  });

  final String id;
  final String name;
  final String imageAsset;
}

class BudgetMealsData {
  const BudgetMealsData({
    required this.band,
    required this.minRm,
    required this.maxRm,
    required this.popularLabel,
    required this.previewItems,
  });

  final PriceBand band;
  final int minRm;
  final int maxRm;
  final String popularLabel;
  final List<BudgetMealPreview> previewItems;

  static BudgetMealsData? forBand(PriceBand? band) {
    if (band == null) return null;
    return _byBand[band];
  }

  static const _byBand = {
    PriceBand.rm1to10: BudgetMealsData(
      band: PriceBand.rm1to10,
      minRm: 1,
      maxRm: 10,
      popularLabel: 'popular Under RM10',
      previewItems: [
        BudgetMealPreview(
          id: 'nasi_lemak_ayam',
          name: 'Nasi Lemak Ayam',
          imageAsset: 'assets/food/rm1_10/nasi_lemak_ayam.png',
        ),
        BudgetMealPreview(
          id: 'nasi_berlauk',
          name: 'Nasi Berlauk',
          imageAsset: 'assets/food/rm1_10/nasi_berlauk.jpg',
        ),
        BudgetMealPreview(
          id: 'roti_canai',
          name: 'Roti Canai',
          imageAsset: 'assets/food/rm1_10/roti_canai.jpeg',
        ),
        BudgetMealPreview(
          id: 'mee_goreng_mamak',
          name: 'Mee Goreng Mamak',
          imageAsset: 'assets/food/rm1_10/mee_goreng_mamak.jpeg',
        ),
      ],
    ),
    PriceBand.rm10to20: BudgetMealsData(
      band: PriceBand.rm10to20,
      minRm: 10,
      maxRm: 20,
      popularLabel: 'popular Under RM15',
      previewItems: [
        BudgetMealPreview(
          id: 'chicken_chop_fried_rice',
          name: 'Fried Rice Chicken Chop',
          imageAsset: 'assets/food/rm10_20/chicken_chop_fried_rice.jpeg',
        ),
        BudgetMealPreview(
          id: 'chicken_butter_milk',
          name: 'Chicken Buttermilk Rice',
          imageAsset: 'assets/food/rm10_20/chicken_butter_milk.jpeg',
        ),
        BudgetMealPreview(
          id: 'shawarma',
          name: 'Shawarma',
          imageAsset: 'assets/food/rm10_20/shawarma.jpeg',
        ),
        BudgetMealPreview(
          id: 'sizzling_mee',
          name: 'Sizzling Mee',
          imageAsset: 'assets/food/rm10_20/sizzling_mee.jpeg',
        ),
      ],
    ),
    PriceBand.rm20to30: BudgetMealsData(
      band: PriceBand.rm20to30,
      minRm: 20,
      maxRm: 30,
      popularLabel: 'popular Under RM15',
      previewItems: [
        BudgetMealPreview(
          id: 'lauk_pauk',
          name: 'Lauk Pauks',
          imageAsset: 'assets/food/rm20_30/lauk_lauk_rembayung.webp',
        ),
        BudgetMealPreview(
          id: 'nasi_arab',
          name: 'Nasi Arab',
          imageAsset: 'assets/food/rm20_30/nasi_arab.jpeg',
        ),
        BudgetMealPreview(
          id: 'shellout',
          name: 'Shellout',
          imageAsset: 'assets/food/rm20_30/shellout.jpeg',
        ),
        BudgetMealPreview(
          id: 'burger_set',
          name: 'Burger Set and Fries',
          imageAsset: 'assets/food/rm20_30/burger_set.jpeg',
        ),
      ],
    ),
  };
}
