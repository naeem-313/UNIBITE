import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../domain/models/food_category.dart';
import '../../../../domain/models/food_item.dart';
import '../../../../domain/models/price_band.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/food_image.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../view_models/main_menu_view_model.dart';

class MainMenuView extends StatefulWidget {
  const MainMenuView({super.key, required this.viewModel});

  final MainMenuViewModel viewModel;

  @override
  State<MainMenuView> createState() => _MainMenuViewState();
}

class _MainMenuViewState extends State<MainMenuView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => widget.viewModel.load(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;

    return UnibiteCanvas(
      child: ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          if (vm.loading) {
            return const Center(
              child: CircularProgressIndicator(color: unibiteOrange),
            );
          }
          final scale = UnibiteLayoutScope.of(context).scale;
          final recommendedItems = vm.recommended.isNotEmpty
              ? vm.recommended
              : vm.suggestions.take(2).toList();
          final hotDealItems = vm.hotDeals.isNotEmpty
              ? vm.hotDeals
              : vm.suggestions.take(2).toList();

          return Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(child: _HeroHeader(scale: scale)),
                  SliverToBoxAdapter(
                    child: _QuickFilterSection(scale: scale),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: scale(14))),
                  SliverToBoxAdapter(child: _ExploreFeatures(scale: scale)),
                  SliverToBoxAdapter(child: SizedBox(height: scale(16))),
                  SliverToBoxAdapter(
                    child: _CategoriesAndRecommended(
                      scale: scale,
                      tiles: MainMenuViewModel.categoryTiles,
                      recommended: recommendedItems,
                      onCategoryTap: (tile) => _openCategory(context, vm, tile),
                      onFoodTap: (item) => _openFood(context, item),
                      onSeeMoreSuggestions: () => context.push('/suggestions'),
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: scale(14))),
                  SliverToBoxAdapter(
                    child: _HotDealsSection(
                      scale: scale,
                      deals: hotDealItems,
                      onFoodTap: (item) => _openFood(context, item),
                      onSeeMore: () => context.push('/hot_deals'),
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: scale(96))),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: scale(15),
                child: const UnibiteBottomNav(activeTab: UnibiteTab.home),
              ),
            ],
          );
        },
      ),
    );
  }

  void _openCategory(BuildContext context, MainMenuViewModel vm, MenuTile t) {
    final cat = t.category;
    if (cat != null) {
      switch (cat) {
        case FoodCategory.local:
          context.push('/local');
        case FoodCategory.western:
          context.push('/western');
        case FoodCategory.drinks:
          context.push('/drinks');
        case FoodCategory.breadDessert:
          context.push('/bread_dessert');
      }
      return;
    }
    final food = vm.foodFor(t);
    if (food != null) _openFood(context, food);
  }

  void _openFood(BuildContext context, FoodItem item) {
    context.push('/food/${item.id}', extra: item);
  }
}

class _ExploreFeatures extends StatelessWidget {
  const _ExploreFeatures({required this.scale});

  final double Function(double) scale;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: scale(12)),
      child: Row(
        children: [
          Expanded(
            child: _FeatureCard(
              scale: scale,
              icon: Icons.casino_rounded,
              title: 'Spin & Bite',
              subtitle: 'Pick your next meal',
              color: const Color(0xFF17579D),
              onTap: () => context.push('/spin-wheel'),
            ),
          ),
          SizedBox(width: scale(10)),
          Expanded(
            child: _FeatureCard(
              scale: scale,
              icon: Icons.auto_awesome_rounded,
              title: 'Moments',
              subtitle: 'Campus food finds',
              color: const Color(0xFFD94632),
              onTap: () => context.push('/moments'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.scale,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final double Function(double) scale;
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(scale(18)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(scale(18)),
        child: Padding(
          padding: EdgeInsets.all(scale(12)),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: scale(28)),
              SizedBox(width: scale(8)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: scale(13))),
                    SizedBox(height: scale(2)),
                    Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white.withValues(alpha: .88), fontSize: scale(9))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroHeader extends StatelessWidget {
  const _HeroHeader({required this.scale});

  final double Function(double) scale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: scale(196),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: scale(-88),
            top: scale(-100),
            child: Container(
              width: scale(618),
              height: scale(313),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.elliptical(scale(309), scale(156.5)),
                ),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [unibiteOrange, unibiteBg],
                  stops: [0.3099, 1.0],
                ),
              ),
            ),
          ),
          Positioned(
            left: scale(108),
            top: scale(29),
            child: SizedBox(
              width: scale(225),
              height: scale(91),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: 0,
                    top: scale(4),
                    child: ImageFiltered(
                      imageFilter: ImageFilter.blur(
                        sigmaX: scale(4),
                        sigmaY: scale(4),
                      ),
                      child: Image.asset(
                        'assets/logo/unibite_logo.png',
                        width: scale(225),
                        height: scale(91),
                        fit: BoxFit.contain,
                        color: Colors.black.withValues(alpha: 0.25),
                      ),
                    ),
                  ),
                  Image.asset(
                    'assets/logo/unibite_logo.png',
                    width: scale(225),
                    height: scale(91),
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: scale(44),
            top: scale(133),
            child: SizedBox(
              width: scale(353),
              height: scale(50),
              child: _SearchBar(scale: scale),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.scale});

  final double Function(double) scale;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(50),
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.12),
      child: InkWell(
        borderRadius: BorderRadius.circular(50),
        onTap: () => context.push('/browse'),
        child: SizedBox(
          height: scale(50),
          child: Row(
            children: [
              SizedBox(width: scale(14)),
              SvgPicture.asset(
                'assets/icons/search.svg',
                width: scale(24),
                height: scale(24),
              ),
              SizedBox(width: scale(12)),
              Expanded(
                child: Text(
                  'search for restaurant & food',
                  style: TextStyle(
                    fontSize: scale(17),
                    height: 22 / 17,
                    letterSpacing: -0.08,
                    color: Colors.black.withValues(alpha: 0.5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickFilterSection extends StatelessWidget {
  const _QuickFilterSection({required this.scale});

  final double Function(double) scale;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: scale(9)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Filter budget',
            style: GoogleFonts.montserrat(
              fontSize: scale(20),
              fontWeight: FontWeight.w700,
              height: 22 / 20,
              letterSpacing: -0.08,
              color: Colors.black,
            ),
          ),
          SizedBox(height: scale(6)),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                _FilterChipPill(
                  scale: scale,
                  label: 'All',
                  onTap: () => context.push('/browse'),
                ),
                SizedBox(width: scale(8)),
                _FilterChipPill(
                  scale: scale,
                  label: 'RM1 - RM10',
                  onTap: () => context.push(
                    '/budget_meals?band=${PriceBand.rm1to10.name}',
                  ),
                ),
                SizedBox(width: scale(8)),
                _FilterChipPill(
                  scale: scale,
                  label: 'RM11 - RM20',
                  onTap: () => context.push(
                    '/budget_meals?band=${PriceBand.rm10to20.name}',
                  ),
                ),
                SizedBox(width: scale(8)),
                _FilterChipPill(
                  scale: scale,
                  label: 'RM21 - RM30',
                  onTap: () => context.push(
                    '/budget_meals?band=${PriceBand.rm20to30.name}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({
    required this.scale,
    required this.label,
    required this.onTap,
  });

  final double Function(double) scale;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: unibiteBlue90,
      borderRadius: BorderRadius.circular(scale(36)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(scale(36)),
        child: Container(
          height: scale(35),
          padding: EdgeInsets.symmetric(horizontal: scale(14)),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.montserrat(
              fontSize: scale(12),
              fontWeight: FontWeight.w700,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  offset: const Offset(0, 0.5),
                  blurRadius: 1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoriesAndRecommended extends StatelessWidget {
  const _CategoriesAndRecommended({
    required this.scale,
    required this.tiles,
    required this.recommended,
    required this.onCategoryTap,
    required this.onFoodTap,
    required this.onSeeMoreSuggestions,
  });

  final double Function(double) scale;
  final List<MenuTile> tiles;
  final List<FoodItem> recommended;
  final void Function(MenuTile) onCategoryTap;
  final void Function(FoodItem) onFoodTap;
  final VoidCallback onSeeMoreSuggestions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: scale(16)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left column: Categories stack
          SizedBox(
            width: scale(178),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Categories',
                  style: GoogleFonts.montserrat(
                    fontSize: scale(20),
                    fontWeight: FontWeight.w700,
                    height: 22 / 20,
                    letterSpacing: -0.08,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: scale(8)),
                for (var i = 0; i < tiles.length; i++) ...[
                  if (i > 0) SizedBox(height: scale(14)),
                  _CategoryPillCard(
                    scale: scale,
                    tile: tiles[i],
                    onTap: () => onCategoryTap(tiles[i]),
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: scale(24)),
          // Right column: Recommended cards + See more >
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onSeeMoreSuggestions,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: scale(4)),
                    child: Text(
                      'Recommended  ›',
                      style: GoogleFonts.montserrat(
                        fontSize: scale(15),
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                for (var i = 0; i < recommended.length && i < 2; i++) ...[
                  if (i > 0) SizedBox(height: scale(12)),
                  _RecommendedCard(
                    scale: scale,
                    item: recommended[i],
                    onTap: () => onFoodTap(recommended[i]),
                  ),
                ],
                SizedBox(height: scale(4)),
                GestureDetector(
                  onTap: onSeeMoreSuggestions,
                  child: Text(
                    'See more >',
                    style: GoogleFonts.archivoBlack(
                      fontSize: scale(11),
                      height: 22 / 11,
                      letterSpacing: -0.08,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryPillCard extends StatelessWidget {
  const _CategoryPillCard({
    required this.scale,
    required this.tile,
    required this.onTap,
  });

  final double Function(double) scale;
  final MenuTile tile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = (tile.category?.label ?? '').toUpperCase();
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: scale(58),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(scale(22)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              offset: Offset(scale(2), scale(3)),
              blurRadius: scale(4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(scale(22)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              FoodImage(asset: tile.imageAsset),
              Container(color: Colors.black.withValues(alpha: 0.18)),
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: scale(6)),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.archivoBlack(
                      fontSize: scale(14),
                      letterSpacing: -0.08,
                      color: Colors.white,
                      shadows: const [
                        Shadow(color: Colors.black54, blurRadius: 6),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  const _RecommendedCard({
    required this.scale,
    required this.item,
    required this.onTap,
  });

  final double Function(double) scale;
  final FoodItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: scale(154),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(scale(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Soft pink "Recommended" banner strip under the image
            Positioned(
              top: scale(70),
              left: 0,
              right: 0,
              height: scale(35),
              child: Container(
                color: unibiteSoftPink,
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.only(right: scale(8), bottom: scale(1)),
                child: Text(
                  'Recommended',
                  style: GoogleFonts.montserrat(
                    fontSize: scale(11.5),
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.08,
                    color: unibiteRed,
                  ),
                ),
              ),
            ),
            // Top rounded food photo
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: scale(87),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(scale(22)),
                child: FoodImage(asset: item.imageAsset),
              ),
            ),
            // Title, price, and star rating
            Positioned(
              top: scale(104),
              left: scale(9),
              right: scale(8),
              bottom: scale(4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.montserrat(
                      fontSize: scale(12.5),
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.08,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: scale(1)),
                  Row(
                    children: [
                      Flexible(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Rm ',
                                style: GoogleFonts.archivoBlack(
                                  fontSize: scale(11.5),
                                  color: unibiteRed,
                                ),
                              ),
                              TextSpan(
                                text: item.price.toStringAsFixed(2),
                                style: GoogleFonts.montserrat(
                                  fontSize: scale(13),
                                  fontWeight: FontWeight.w700,
                                  color: unibiteRed,
                                ),
                              ),
                            ],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: scale(4)),
                      Image.asset(
                        'assets/icons/star.png',
                        width: scale(14),
                        height: scale(14),
                      ),
                      SizedBox(width: scale(3)),
                      Flexible(
                        child: Text(
                          '${item.rating.toStringAsFixed(1)} Star Ratings',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.montserrat(
                            fontSize: scale(9.2),
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.08,
                            color: const Color(0xFFFB9300),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HotDealsSection extends StatelessWidget {
  const _HotDealsSection({
    required this.scale,
    required this.deals,
    required this.onFoodTap,
    required this.onSeeMore,
  });

  final double Function(double) scale;
  final List<FoodItem> deals;
  final void Function(FoodItem) onFoodTap;
  final VoidCallback onSeeMore;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: scale(6)),
      padding: EdgeInsets.fromLTRB(scale(10), scale(18), scale(10), scale(22)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scale(54)),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: scale(10)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onSeeMore,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: scale(4)),
                    child: Text(
                      'Hot Deals',
                      style: GoogleFonts.montserrat(
                        fontSize: scale(18),
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: onSeeMore,
                  child: Text(
                    'See more >',
                    style: GoogleFonts.montserrat(
                      fontSize: scale(14),
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: scale(10)),
          Row(
            children: [
              for (var i = 0; i < deals.length && i < 2; i++) ...[
                if (i > 0) SizedBox(width: scale(10)),
                Expanded(
                  child: _HotDealCard(
                    scale: scale,
                    item: deals[i],
                    onTap: () => onFoodTap(deals[i]),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _HotDealCard extends StatelessWidget {
  const _HotDealCard({
    required this.scale,
    required this.item,
    required this.onTap,
  });

  final double Function(double) scale;
  final FoodItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          SizedBox(
            height: scale(174),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(scale(21)),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  FoodImage(asset: item.imageAsset),
                  Positioned(
                    left: 0,
                    top: scale(20),
                    child: Container(
                      color: unibiteDealRed,
                      padding: EdgeInsets.symmetric(
                        horizontal: scale(6),
                        vertical: scale(4),
                      ),
                      child: Text(
                        'Shocking sales',
                        style: GoogleFonts.montserrat(
                          fontSize: scale(10),
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: scale(6)),
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: GoogleFonts.montserrat(
              fontSize: scale(14),
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Rm ',
                  style: GoogleFonts.montserrat(
                    fontSize: scale(11),
                    fontWeight: FontWeight.w700,
                    color: unibiteRed,
                  ),
                ),
                TextSpan(
                  text: item.price.toStringAsFixed(2),
                  style: GoogleFonts.montserrat(
                    fontSize: scale(16),
                    fontWeight: FontWeight.w700,
                    color: unibiteRed,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
