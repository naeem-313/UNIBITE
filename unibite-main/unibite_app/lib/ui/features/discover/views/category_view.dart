import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/food_repository.dart';
import '../../../../domain/models/food_category.dart';
import '../../../../domain/models/food_item.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_category_background.dart';
import '../../../core/widgets/unibite_category_food_card.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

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

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final repo = context.read<FoodRepository>();

    return UnibiteScreenShell(
      activeTab: UnibiteTab.none,
      title: category.label,
      background: const UnibiteCategoryBackground(),
      child: FutureBuilder<List<FoodItem>>(
        future: repo.getByCategory(category),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(color: unibiteOrange),
            );
          }
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return const Center(child: Text('No items found in this category'));
          }
          return CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: scale(30))),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: scale(25)),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: scale(18),
                    mainAxisSpacing: scale(20),
                    childAspectRatio: 0.82,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final item = items[index];
                    return UnibiteCategoryFoodCard(
                      imageAsset: item.imageAsset,
                      name: item.name,
                      onTap: () =>
                          context.push('/food/${item.id}', extra: item),
                    );
                  }, childCount: items.length),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: scale(110))),
            ],
          );
        },
      ),
    );
  }
}
