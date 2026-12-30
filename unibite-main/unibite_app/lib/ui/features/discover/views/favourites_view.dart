import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/food_repository.dart';
import '../../../../domain/models/food_item.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/settings/app_settings_view_model.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_horizontal_food_card.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class FavouritesView extends StatelessWidget {
  const FavouritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return const UnibiteCanvas(child: _FavouritesBody());
  }
}

class _FavouritesBody extends StatelessWidget {
  const _FavouritesBody();

  static const _fallbackIds = [
    'chicken_chop',
    'ayam_gepuk',
    'zus_spanish_latte',
    'burger_set',
  ];

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final repo = context.read<FoodRepository>();
    final settings = context.watch<AppSettingsViewModel?>();
    final ids = settings?.favouriteIds ?? _fallbackIds;

    return UnibiteScreenShell(
      activeTab: UnibiteTab.favorite,
      title: 'Favourites',
      showBackButton: false,
      showTitleUnderline: true,
      child: FutureBuilder<List<FoodItem>>(
        future: repo.getByIds(ids),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(color: unibiteOrange),
            );
          }
          final items = snap.data ?? const [];
          if (items.isEmpty) {
            return Center(
              child: Text(
                'No favourite meals yet.\nTap the heart icon on any dish!',
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  fontSize: scale(15),
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }
          return ListView.separated(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            padding: EdgeInsets.fromLTRB(
              scale(18),
              scale(28),
              scale(18),
              scale(100),
            ),
            itemCount: items.length,
            separatorBuilder: (_, _) => SizedBox(height: scale(18)),
            itemBuilder: (context, index) {
              final item = items[index];
              return UnibiteHorizontalFoodCard(
                item: item,
                variant: HorizontalFoodCardVariant.orange,
                showDistance: true,
                onTap: () => context.push('/food/${item.id}', extra: item),
              );
            },
          );
        },
      ),
    );
  }
}
