import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_food_tile.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class HotDealsView extends StatelessWidget {
  const HotDealsView({super.key});

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: const _HotDealsBody());
  }
}

class _HotDealsBody extends StatelessWidget {
  const _HotDealsBody();

  static const _deals = [
    _DealItem(
      id: 'muiz_hot_chicken',
      image: 'assets/food/rm1_10/muiz_hot_chicken.jpeg',
    ),
    _DealItem(id: 'nasi_lemak', image: 'assets/food/rm1_10/nasi_lemak.jpeg'),
    _DealItem(
      id: 'chicken_chop',
      image: 'assets/food/rm10_20/chicken_chop.jpeg',
    ),
    _DealItem(
      id: 'pink_lemonade_zuss',
      image: 'assets/food/rm1_10/pink_lemonade_zuss.jpeg',
    ),
    _DealItem(id: 'roti_canai', image: 'assets/food/rm1_10/roti_canai.jpeg'),
    _DealItem(
      id: 'lemonade_mixue',
      image: 'assets/food/rm1_10/lemonade_mixue.jpeg',
    ),
    _DealItem(
      id: 'mixue_sundae',
      image: 'assets/food/rm1_10/vanilla_red_beans_mixue.jpeg',
    ),
    _DealItem(id: 'nasi_arab', image: 'assets/food/rm20_30/nasi_arab.jpeg'),
  ];

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    return UnibiteScreenShell(
      activeTab: UnibiteTab.hot,
      title: 'HOT DEALS',
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: scale(30)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: scale(25)),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Hot deals today 🔥',
                      style: GoogleFonts.inter(
                        fontSize: scale(18),
                        fontWeight: FontWeight.w900,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: scale(15)),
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
                childAspectRatio: 1,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = _deals[index];
                return UnibiteFoodTile(
                  imageAsset: item.image,
                  onTap: () => context.push('/food/${item.id}'),
                );
              }, childCount: _deals.length),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: scale(110))),
        ],
      ),
    );
  }
}

class _DealItem {
  const _DealItem({required this.id, required this.image});
  final String id;
  final String image;
}
