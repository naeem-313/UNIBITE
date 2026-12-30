import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../domain/models/food_item.dart';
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
          final isDark = Theme.of(context).brightness == Brightness.dark;
          final headingColor = isDark ? Colors.white : Colors.black;

          final recommended = _pickRecommended(vm);
          final hotDeals = _pickHotDeals(vm);

          return Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(child: _HeroHeader(scale: scale)),
                  // Quick Filter budget
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        scale(14),
                        scale(8),
                        scale(14),
                        scale(6),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quick Filter budget',
                            style: GoogleFonts.montserrat(
                              fontSize: scale(19),
                              fontWeight: FontWeight.w800,
                              color: headingColor,
                            ),
                          ),
                          SizedBox(height: scale(10)),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            child: Row(
                              children: [
                                _BudgetPill(
                                  label: 'All',
                                  onTap: () => context.push('/filter'),
                                ),
                                SizedBox(width: scale(8)),
                                _BudgetPill(
                                  label: 'RM1 - RM10',
                                  onTap: () =>
                                      context.push('/filter?band=rm1to10'),
                                ),
                                SizedBox(width: scale(8)),
                                _BudgetPill(
                                  label: 'RM11 - RM20',
                                  onTap: () =>
                                      context.push('/filter?band=rm10to20'),
                                ),
                                SizedBox(width: scale(8)),
                                _BudgetPill(
                                  label: 'RM21 - RM30',
                                  onTap: () =>
                                      context.push('/filter?band=rm20to30'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Categories (left) + Recommended cards (right)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        scale(14),
                        scale(14),
                        scale(14),
                        scale(6),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left column: Categories
                          Expanded(
                            flex: 46,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Categories',
                                  style: GoogleFonts.montserrat(
                                    fontSize: scale(19),
                                    fontWeight: FontWeight.w800,
                                    color: headingColor,
                                  ),
                                ),
                                SizedBox(height: scale(10)),
                                _CategoryBanner(
                                  label: 'LOCAL',
                                  imageAsset:
                                      'assets/food/rm1_10/kuih_muih.jpeg',
                                  onTap: () => context.push('/local'),
                                ),
                                SizedBox(height: scale(12)),
                                _CategoryBanner(
                                  label: 'DRINKS',
                                  imageAsset:
                                      'assets/food/rm10_20/zus_coffee_-_spanish_latte.jpeg',
                                  onTap: () => context.push('/drinks'),
                                ),
                                SizedBox(height: scale(12)),
                                _CategoryBanner(
                                  label: 'WESTERN',
                                  imageAsset:
                                      'assets/food/rm20_30/burger_set.jpeg',
                                  onTap: () => context.push('/western'),
                                ),
                                SizedBox(height: scale(12)),
                                _CategoryBanner(
                                  label: 'BREAD & DESSERT',
                                  imageAsset:
                                      'assets/food/rm10_20/zuss_bread.jpeg',
                                  onTap: () => context.push('/bread_dessert'),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: scale(12)),
                          // Right column: Recommended cards + See more >
                          Expanded(
                            flex: 54,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                SizedBox(height: scale(6)),
                                for (
                                  int i = 0;
                                  i < recommended.length;
                                  i++
                                ) ...[
                                  _RecommendedCard(
                                    item: recommended[i],
                                    onTap: () =>
                                        _openFood(context, recommended[i]),
                                  ),
                                  if (i < recommended.length - 1)
                                    SizedBox(height: scale(12)),
                                ],
                                SizedBox(height: scale(6)),
                                GestureDetector(
                                  onTap: () => context.push('/suggestions'),
                                  child: Text(
                                    'See more >',
                                    style: GoogleFonts.montserrat(
                                      fontSize: scale(12.5),
                                      fontWeight: FontWeight.w800,
                                      color: headingColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Bottom Hot Deals rounded white section
                  SliverToBoxAdapter(
                    child: Container(
                      margin: EdgeInsets.fromLTRB(
                        scale(8),
                        scale(14),
                        scale(8),
                        scale(92),
                      ),
                      padding: EdgeInsets.fromLTRB(
                        scale(12),
                        scale(14),
                        scale(12),
                        scale(16),
                      ),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF2B2019) : Colors.white,
                        borderRadius: BorderRadius.circular(scale(26)),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Hot Deals',
                                style: GoogleFonts.montserrat(
                                  fontSize: scale(19),
                                  fontWeight: FontWeight.w800,
                                  color: headingColor,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => context.push('/hot_deals'),
                                child: Text(
                                  'See more >',
                                  style: GoogleFonts.montserrat(
                                    fontSize: scale(13),
                                    fontWeight: FontWeight.w800,
                                    color: headingColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: scale(10)),
                          Row(
                            children: [
                              for (int i = 0; i < hotDeals.length; i++) ...[
                                Expanded(
                                  child: _HotDealPreviewCard(
                                    item: hotDeals[i],
                                    onTap: () =>
                                        _openFood(context, hotDeals[i]),
                                  ),
                                ),
                                if (i == 0) SizedBox(width: scale(10)),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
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

  List<FoodItem> _pickRecommended(MainMenuViewModel vm) {
    final preferred = [
      vm.foodById('zus_americano'),
      vm.foodById('ayam_gepuk'),
    ].whereType<FoodItem>().toList();
    if (preferred.length == 2) return preferred;
    return vm.suggestions.take(2).toList();
  }

  List<FoodItem> _pickHotDeals(MainMenuViewModel vm) {
    final preferred = [
      vm.foodById('naan_cheese'),
      vm.foodById('chicken_chop'),
    ].whereType<FoodItem>().toList();
    if (preferred.length == 2) return preferred;
    return vm.suggestions.take(2).toList();
  }

  void _openFood(BuildContext context, FoodItem item) {
    context.push('/food/${item.id}', extra: item);
  }
}

class _HeroHeader extends StatelessWidget {
  const _HeroHeader({required this.scale});

  final double Function(double) scale;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: scale(186),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: scale(-88),
            top: scale(-100),
            child: Container(
              width: scale(618),
              height: scale(296),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.elliptical(scale(309), scale(148)),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [unibiteOrange, isDark ? unibiteDarkBg : unibiteBg],
                  stops: const [0.35, 1.0],
                ),
              ),
            ),
          ),
          Positioned(
            left: scale(104),
            top: scale(24),
            child: SizedBox(
              width: scale(232),
              height: scale(86),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    left: 0,
                    top: scale(3),
                    child: ImageFiltered(
                      imageFilter: ImageFilter.blur(
                        sigmaX: scale(3),
                        sigmaY: scale(3),
                      ),
                      child: Image.asset(
                        'assets/logo/unibite_logo.png',
                        width: scale(232),
                        height: scale(86),
                        fit: BoxFit.contain,
                        color: Colors.black.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                  Image.asset(
                    'assets/logo/unibite_logo.png',
                    width: scale(232),
                    height: scale(86),
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: scale(40),
            right: scale(40),
            top: scale(122),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(50),
              elevation: 3,
              shadowColor: Colors.black.withValues(alpha: 0.16),
              child: InkWell(
                borderRadius: BorderRadius.circular(50),
                onTap: () => context.push('/search'),
                child: SizedBox(
                  height: scale(48),
                  child: Row(
                    children: [
                      SizedBox(width: scale(16)),
                      Icon(
                        Icons.search,
                        size: scale(24),
                        color: Colors.black87,
                      ),
                      SizedBox(width: scale(10)),
                      Expanded(
                        child: Text(
                          'search for restaurant & food',
                          style: GoogleFonts.montserrat(
                            fontSize: scale(15),
                            color: Colors.black.withValues(alpha: 0.45),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BudgetPill extends StatelessWidget {
  const _BudgetPill({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Material(
      color: unibiteBlue,
      borderRadius: BorderRadius.circular(50),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(50),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: scale(14),
            vertical: scale(9),
          ),
          child: Text(
            label,
            style: GoogleFonts.montserrat(
              fontSize: scale(12),
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryBanner extends StatelessWidget {
  const _CategoryBanner({
    required this.label,
    required this.imageAsset,
    required this.onTap,
  });

  final String label;
  final String imageAsset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: scale(58),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(scale(22)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.20),
              offset: Offset(0, scale(3)),
              blurRadius: scale(6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(scale(22)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              FoodImage(asset: imageAsset),
              Container(color: Colors.black.withValues(alpha: 0.24)),
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: scale(6)),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.montserrat(
                      fontSize: scale(14),
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      shadows: const [
                        Shadow(color: Colors.black87, blurRadius: 6),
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
  const _RecommendedCard({required this.item, required this.onTap});

  final FoodItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2B2019) : Colors.white,
          borderRadius: BorderRadius.circular(scale(18)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: scale(96),
              width: double.infinity,
              child: FoodImage(asset: item.imageAsset),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                scale(8),
                scale(4),
                scale(8),
                scale(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Recommended',
                      style: GoogleFonts.montserrat(
                        fontSize: scale(10.5),
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFC62828),
                      ),
                    ),
                  ),
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.montserrat(
                      fontSize: scale(12.5),
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: scale(3)),
                  Row(
                    children: [
                      Text(
                        'Rm ${item.price.toStringAsFixed(2)}',
                        style: GoogleFonts.montserrat(
                          fontSize: scale(11.5),
                          fontWeight: FontWeight.w800,
                          color: unibitePriceRed,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.star,
                        size: scale(13),
                        color: const Color(0xFFFFB300),
                      ),
                      SizedBox(width: scale(2)),
                      Text(
                        '${item.rating.toStringAsFixed(1)} Star Ratings',
                        style: GoogleFonts.montserrat(
                          fontSize: scale(9),
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFE5A000),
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

class _HotDealPreviewCard extends StatelessWidget {
  const _HotDealPreviewCard({required this.item, required this.onTap});

  final FoodItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(scale(16)),
            child: SizedBox(
              height: scale(140),
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  FoodImage(asset: item.imageAsset),
                  Positioned(
                    top: scale(10),
                    left: 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: scale(8),
                        vertical: scale(3),
                      ),
                      decoration: BoxDecoration(
                        color: unibiteShockingRed,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(scale(6)),
                          bottomRight: Radius.circular(scale(6)),
                        ),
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
            style: GoogleFonts.montserrat(
              fontSize: scale(13.5),
              fontWeight: FontWeight.w800,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          Text(
            'Rm ${item.price.toStringAsFixed(2)}',
            style: GoogleFonts.montserrat(
              fontSize: scale(13),
              fontWeight: FontWeight.w800,
              color: unibitePriceRed,
            ),
          ),
        ],
      ),
    );
  }
}
