import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/food_repository.dart';
import '../../../../domain/models/food_item.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_horizontal_food_card.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class SuggestionsView extends StatelessWidget {
  const SuggestionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const UnibiteCanvas(child: _SuggestionsBody());
  }
}

class _SuggestionsBody extends StatelessWidget {
  const _SuggestionsBody();

  static const _recommendedIds = [
    'nasi_lemak',
    'chicken_chop',
    'roti_canai',
    'zus_spanish_latte',
    'nasi_kandar',
    'ayam_gepuk',
    'naan_cheese',
    'shawarma',
  ];

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final repo = context.read<FoodRepository>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return UnibiteScreenShell(
      title: 'Recommended',
      activeTab: UnibiteTab.none,
      onBack: () => context.canPop() ? context.pop() : context.go('/home'),
      child: FutureBuilder<List<FoodItem>>(
        future: repo.getByIds(_recommendedIds),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(color: unibiteOrange),
            );
          }
          final items = snap.data ?? const [];
          return CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    scale(18),
                    scale(22),
                    scale(18),
                    scale(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Suggestions You Might Love!',
                        style: GoogleFonts.montserrat(
                          fontSize: scale(19),
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFFC23B2B),
                        ),
                      ),
                      SizedBox(height: scale(4)),
                      Text(
                        'Explore tasty meals picked just for you',
                        style: GoogleFonts.montserrat(
                          fontSize: scale(13.5),
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: scale(18)),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final item = items[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: scale(16)),
                      child: UnibiteHorizontalFoodCard(
                        item: item,
                        variant: HorizontalFoodCardVariant.orange,
                        onTap: () =>
                            context.push('/food/${item.id}', extra: item),
                      ),
                    );
                  }, childCount: items.length),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: scale(88))),
            ],
          );
        },
      ),
    );
  }
}
