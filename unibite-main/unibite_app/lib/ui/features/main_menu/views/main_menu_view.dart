import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../domain/models/food_category.dart';
import '../../../../domain/models/food_item.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/food_image.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_food_tile.dart';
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
          final canvasWidth = UnibiteLayoutScope.of(context).canvasWidth;
          return Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: _HeroHeader(scale: scale, canvasWidth: canvasWidth),
                  ),
                  SliverToBoxAdapter(
                    child: _SectionTitle('Suggestions', scale: scale),
                  ),
                  SliverToBoxAdapter(
                    child: _ImageGrid(
                      scale: scale,
                      children: vm.suggestions
                          .map(
                            (f) => _FoodTile(
                              image: f.imageAsset,
                              onTap: () => _openFood(context, f),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: scale(6),
                        right: scale(12),
                        top: scale(4),
                      ),
                      child: Row(
                        children: [
                          const Spacer(),
                          GestureDetector(
                            onTap: () => context.push('/suggestions'),
                            child: Text(
                              'See All..',
                              style: _heading(context, scale(15)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: _SectionTitle('Categories', scale: scale),
                  ),
                  SliverToBoxAdapter(
                    child: _CategoryGrid(
                      scale: scale,
                      tiles: MainMenuViewModel.categoryTiles,
                      labelFor: (t) => t.category?.label ?? '',
                      onTap: (t) {
                        final cat = t.category;
                        if (cat != null) {
                          if (cat == FoodCategory.local) {
                            context.push('/local');
                          } else if (cat == FoodCategory.western) {
                            context.push('/western');
                          } else if (cat == FoodCategory.drinks) {
                            context.push('/drinks');
                          } else if (cat == FoodCategory.breadDessert) {
                            context.push('/bread_dessert');
                          } else {
                            context.push('/browse?category=${cat.name}');
                          }
                          return;
                        }
                        final food = vm.foodFor(t);
                        if (food != null) _openFood(context, food);
                      },
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: scale(90))),
                ],
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: scale(15),
                child: const UnibiteBottomNav(activeTab: UnibiteTab.none),
              ),
            ],
          );
        },
      ),
    );
  }

  void _openFood(BuildContext context, FoodItem item) {
    context.push('/food/${item.id}', extra: item);
  }

  static TextStyle _heading(BuildContext context, double size) =>
      GoogleFonts.archivoBlack(
        fontSize: size,
        height: 22 / 20,
        letterSpacing: -0.08,
        color: Colors.black,
      );
}

class _HeroHeader extends StatelessWidget {
  const _HeroHeader({required this.scale, required this.canvasWidth});

  final double Function(double) scale;
  final double canvasWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: scale(196),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Top ellipse background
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
          // Logo size and position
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
          // Search box absolute placement
          Positioned(
            left: scale(44),
            top: scale(126),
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
      elevation: 3,
      shadowColor: Colors.black.withValues(alpha: 0.2),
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text, {required this.scale});

  final String text;
  final double Function(double) scale;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(scale(12), scale(11), scale(12), scale(8)),
      child: Text(text, style: _MainMenuViewState._heading(context, scale(20))),
    );
  }
}

Widget _gridChild(List<Widget> children, int index) =>
    index < children.length ? children[index] : const SizedBox();

class _ImageGrid extends StatelessWidget {
  const _ImageGrid({required this.scale, required this.children});

  final double Function(double) scale;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: scale(15)),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _gridChild(children, 0)),
              SizedBox(width: scale(12)),
              Expanded(child: _gridChild(children, 1)),
            ],
          ),
          SizedBox(height: scale(12)),
          Row(
            children: [
              Expanded(child: _gridChild(children, 2)),
              SizedBox(width: scale(12)),
              Expanded(child: _gridChild(children, 3)),
            ],
          ),
        ],
      ),
    );
  }
}

class _FoodTile extends StatelessWidget {
  const _FoodTile({required this.image, this.onTap});

  final String image;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return UnibiteFoodTile(
      imageAsset: image,
      onTap: onTap,
      height: 137,
      shadowColor: Colors.black.withValues(alpha: 0.25),
      shadowOffset: const Offset(6, 4),
      shadowBlurRadius: 4,
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({
    required this.scale,
    required this.tiles,
    required this.labelFor,
    required this.onTap,
  });

  final double Function(double) scale;
  final List<MenuTile> tiles;
  final String Function(MenuTile) labelFor;
  final void Function(MenuTile) onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: scale(20)),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _CategoryTile(
                  tile: tiles[0],
                  label: labelFor(tiles[0]),
                  onTap: () => onTap(tiles[0]),
                ),
              ),
              SizedBox(width: scale(12)),
              Expanded(
                child: _CategoryTile(
                  tile: tiles[1],
                  label: labelFor(tiles[1]),
                  onTap: () => onTap(tiles[1]),
                ),
              ),
            ],
          ),
          SizedBox(height: scale(15)),
          Row(
            children: [
              Expanded(
                child: _CategoryTile(
                  tile: tiles[2],
                  label: labelFor(tiles[2]),
                  onTap: () => onTap(tiles[2]),
                ),
              ),
              SizedBox(width: scale(12)),
              Expanded(
                child: _CategoryTile(
                  tile: tiles[3],
                  label: labelFor(tiles[3]),
                  onTap: () => onTap(tiles[3]),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.tile,
    required this.label,
    required this.onTap,
  });

  final MenuTile tile;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final h = scale(137);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(scale(22)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              offset: Offset(scale(6), scale(4)),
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
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(bottom: scale(8)),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.archivoBlack(
                      fontSize: scale(15),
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
