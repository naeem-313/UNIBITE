import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_category_food_card.dart';
import '../../../core/widgets/unibite_price_range_title.dart';
import '../../../core/widgets/unibite_screen_shell.dart';
import '../../../core/widgets/unibite_view_more_button.dart';
import '../models/budget_meals_data.dart';

class BudgetMealsView extends StatelessWidget {
  const BudgetMealsView({super.key, required this.data});

  final BudgetMealsData data;

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: _BudgetMealsBody(data: data));
  }
}

class _BudgetMealsBody extends StatelessWidget {
  const _BudgetMealsBody({required this.data});

  final BudgetMealsData data;

  void _onViewMore(BuildContext context) {
    final next = data.band.next;
    if (next == null) {
      context.push('/suggestions');
      return;
    }
    context.push('/budget_meals?band=${next.name}');
  }

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    return UnibiteScreenShell(
      activeTab: UnibiteTab.filter,
      title: 'BUDGET MEALS',
      onBack: () => context.pop(),
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: scale(12)),
                UnibitePriceRangeTitle(minRm: data.minRm, maxRm: data.maxRm),
                SizedBox(height: scale(28)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: scale(28)),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '🔥 ${data.popularLabel}',
                      style: GoogleFonts.archivoBlack(
                        fontSize: scale(16),
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: scale(16)),
              ],
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: scale(25)),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: scale(16),
                mainAxisSpacing: scale(16),
                childAspectRatio: 0.82,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = data.previewItems[index];
                return UnibiteCategoryFoodCard(
                  imageAsset: item.imageAsset,
                  name: item.name,
                  onTap: () => context.push('/food/${item.id}'),
                );
              }, childCount: data.previewItems.length),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: scale(24)),
                Center(
                  child: UnibiteViewMoreButton(
                    onTap: () => _onViewMore(context),
                  ),
                ),
                SizedBox(height: scale(110)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
