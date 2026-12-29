import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_food_tile.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class SuggestionsView extends StatelessWidget {
  const SuggestionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: const _SuggestionsBody());
  }
}

class _SuggestionsBody extends StatelessWidget {
  const _SuggestionsBody();

  static const _suggestions = [
    _SuggestionItem(
      id: 'nasi_kandar',
      image: 'assets/food/rm10_20/nasi_kandar.jpeg',
    ),
    _SuggestionItem(
      id: 'muiz_hot_chicken',
      image: 'assets/food/rm1_10/muiz_hot_chicken.jpeg',
    ),
    _SuggestionItem(
      id: 'nasi_lemak_ayam',
      image: 'assets/food/rm1_10/nasi_lemak_ayam.png',
    ),
    _SuggestionItem(
      id: 'mixue_sundae',
      image: 'assets/food/rm1_10/vanilla_red_beans_mixue.jpeg',
    ),
    _SuggestionItem(
      id: 'ayam_gepuk',
      image: 'assets/food/rm10_20/ayam_gepuk.jpeg',
    ),
    _SuggestionItem(
      id: 'nasi_lemak',
      image: 'assets/food/rm1_10/nasi_lemak.jpeg',
    ),
    _SuggestionItem(
      id: 'zus_spanish_latte',
      image: 'assets/food/rm10_20/zus_coffee_-_spanish_latte.jpeg',
    ),
    _SuggestionItem(
      id: 'zuss_bread',
      image: 'assets/food/rm10_20/zuss_bread.jpeg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    return UnibiteScreenShell(
      title: 'SUGGESTIONS',
      activeTab: UnibiteTab.none,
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
                      'Suggestions Food you might love to see..',
                      style: GoogleFonts.inter(
                        fontSize: scale(18),
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFFD32F2F),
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
                final item = _suggestions[index];
                return UnibiteFoodTile(
                  imageAsset: item.image,
                  onTap: () => context.push('/food/${item.id}'),
                );
              }, childCount: _suggestions.length),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: scale(110))),
        ],
      ),
    );
  }
}

class _SuggestionItem {
  const _SuggestionItem({required this.id, required this.image});
  final String id;
  final String image;
}
