import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_food_tile.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class FavouritesView extends StatelessWidget {
  const FavouritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: const _FavouritesBody());
  }
}

class _FavouritesBody extends StatelessWidget {
  const _FavouritesBody();

  static const _favorites = [
    _FavoriteItem(
      id: 'mixue_vanilla_boba',
      image: 'assets/food/rm1_10/mixue_vanilla_boba.jpeg',
    ),
    _FavoriteItem(
      id: 'nasi_lemak',
      image: 'assets/food/rm1_10/nasi_lemak.jpeg',
    ),
    _FavoriteItem(
      id: 'burger_set',
      image: 'assets/food/rm20_30/burger_set.jpeg',
    ),
    _FavoriteItem(
      id: 'zus_americano',
      image: 'assets/food/rm1_10/zus_coffee_-_americano.jpeg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    return UnibiteScreenShell(
      activeTab: UnibiteTab.favorite,
      title: 'FAVOURITES',
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: scale(45))),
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
                final item = _favorites[index];
                return UnibiteFoodTile(
                  imageAsset: item.image,
                  onTap: () => context.push('/food/${item.id}'),
                );
              }, childCount: _favorites.length),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: scale(110))),
        ],
      ),
    );
  }
}

class _FavoriteItem {
  const _FavoriteItem({required this.id, required this.image});
  final String id;
  final String image;
}
