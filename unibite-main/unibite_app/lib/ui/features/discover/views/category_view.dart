import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/food_repository.dart';
import '../../../../domain/models/food_category.dart';
import '../../../../domain/models/food_item.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/food_image.dart';
import '../../../core/widgets/unibite_back_button.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_horizontal_food_card.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key, required this.category});

  final FoodCategory category;

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: _CategoryBody(category: category));
  }
}

class _CategoryBody extends StatelessWidget {
  const _CategoryBody({required this.category});

  final FoodCategory category;

  String get _title => switch (category) {
    FoodCategory.local => 'Local',
    FoodCategory.western => 'Western',
    FoodCategory.drinks => 'Drinks',
    FoodCategory.breadDessert => 'Bread & Dessert',
  };

  String get _heroAsset => switch (category) {
    FoodCategory.local => 'assets/food/rm20_30/lauk_lauk_rembayung.webp',
    FoodCategory.western => 'assets/food/rm20_30/burger_set.jpeg',
    FoodCategory.drinks => 'assets/food/rm1_10/zus_coffee_-_americano.jpeg',
    FoodCategory.breadDessert => 'assets/food/rm10_20/zuss_bread.jpeg',
  };

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final repo = context.read<FoodRepository>();

    return Stack(
      children: [
        SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  scale(22),
                  scale(14),
                  scale(22),
                  scale(14),
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: UnibiteBackButton(
                        onTap: () => context.canPop()
                            ? context.pop()
                            : context.go('/home'),
                      ),
                    ),
                    SizedBox(height: scale(10)),
                    Text(
                      _title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: scale(34),
                        fontWeight: FontWeight.w900,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: FutureBuilder<List<FoodItem>>(
                  future: repo.getByCategory(category),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState != ConnectionState.done) {
                      return const Center(
                        child: CircularProgressIndicator(color: unibiteOrange),
                      );
                    }
                    final items = snapshot.data ?? const [];
                    return CustomScrollView(
                      physics: const BouncingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      slivers: [
                        // Rounded hero banner
                        SliverToBoxAdapter(
                          child: ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(scale(30)),
                              topRight: Radius.circular(scale(30)),
                            ),
                            child: SizedBox(
                              height: scale(260),
                              width: double.infinity,
                              child: FoodImage(asset: _heroAsset),
                            ),
                          ),
                        ),
                        // Orange rounded sheet containing white food cards
                        SliverToBoxAdapter(
                          child: Transform.translate(
                            offset: Offset(0, -scale(24)),
                            child: Container(
                              constraints: BoxConstraints(
                                minHeight: scale(420),
                              ),
                              decoration: BoxDecoration(
                                color: unibiteOrange,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(scale(28)),
                                  topRight: Radius.circular(scale(28)),
                                ),
                              ),
                              padding: EdgeInsets.fromLTRB(
                                scale(18),
                                scale(18),
                                scale(18),
                                scale(110),
                              ),
                              child: items.isEmpty
                                  ? Center(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          top: scale(40),
                                        ),
                                        child: Text(
                                          'No items found in this category',
                                          style: GoogleFonts.montserrat(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    )
                                  : Column(
                                      children: [
                                        for (int i = 0; i < items.length; i++)
                                          Padding(
                                            padding: EdgeInsets.only(
                                              bottom: scale(14),
                                            ),
                                            child: UnibiteHorizontalFoodCard(
                                              item: items[i],
                                              variant: HorizontalFoodCardVariant
                                                  .white,
                                              onTap: () => context.push(
                                                '/food/${items[i].id}',
                                                extra: items[i],
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: scale(15),
          child: const UnibiteBottomNav(activeTab: UnibiteTab.none),
        ),
      ],
    );
  }
}
