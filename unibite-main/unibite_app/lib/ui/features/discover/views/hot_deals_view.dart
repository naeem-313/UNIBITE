import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/food_image.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class HotDealsView extends StatelessWidget {
  const HotDealsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const UnibiteCanvas(child: _HotDealsBody());
  }
}

class _HotDealsBody extends StatelessWidget {
  const _HotDealsBody();

  static const _deals = [
    _DealItem(
      id: 'muiz_hot_chicken',
      name: 'Ayam Goreng crispy',
      image: 'assets/food/rm1_10/muiz_hot_chicken.jpeg',
      dealPrice: 2.00,
      originalPrice: 3.00,
      distance: '100m',
    ),
    _DealItem(
      id: 'nasi_lemak',
      name: 'Nasi Lemak',
      image: 'assets/food/rm1_10/nasi_lemak.jpeg',
      dealPrice: 2.00,
      originalPrice: 3.00,
      distance: '600m',
    ),
    _DealItem(
      id: 'chicken_chop',
      name: 'Chicken Chop',
      image: 'assets/food/rm10_20/chicken_chop.jpeg',
      dealPrice: 10.90,
      originalPrice: 12.90,
      distance: '300m',
    ),
    _DealItem(
      id: 'pink_lemonade_zuss',
      name: 'Pink Lemonade',
      image: 'assets/food/rm1_10/pink_lemonade_zuss.jpeg',
      dealPrice: 8.00,
      originalPrice: 9.20,
      distance: '500m',
    ),
    _DealItem(
      id: 'roti_canai',
      name: 'Roti Canai',
      image: 'assets/food/rm1_10/roti_canai.jpeg',
      dealPrice: 1.00,
      originalPrice: 1.50,
      distance: '600m',
    ),
    _DealItem(
      id: 'ayam_gepuk',
      name: 'Ayam Gepuk',
      image: 'assets/food/rm10_20/ayam_gepuk.jpeg',
      dealPrice: 10.50,
      originalPrice: 12.50,
      distance: '300m',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return UnibiteScreenShell(
      activeTab: UnibiteTab.none,
      title: 'Hot Deals',
      showTitleUnderline: true,
      onBack: () => context.canPop() ? context.pop() : context.go('/home'),
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                scale(16),
                scale(18),
                scale(16),
                scale(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: scale(12),
                      vertical: scale(5),
                    ),
                    decoration: BoxDecoration(
                      color: unibiteOrange,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      'Hot deals today 🔥',
                      style: GoogleFonts.montserrat(
                        fontSize: scale(16),
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: scale(8)),
                  Text(
                    'Discover affordable meals and\nexclusive deals near you!',
                    style: GoogleFonts.montserrat(
                      fontSize: scale(14.5),
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: scale(12)),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: scale(14),
                      vertical: scale(12),
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF33261C)
                          : const Color(0xFFFDE3C0),
                      borderRadius: BorderRadius.circular(scale(14)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: scale(40),
                          height: scale(40),
                          decoration: BoxDecoration(
                            color: unibiteOrange.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.campaign,
                            color: unibiteShockingRed,
                            size: scale(24),
                          ),
                        ),
                        SizedBox(width: scale(12)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Student deals',
                                style: GoogleFonts.montserrat(
                                  fontSize: scale(14.5),
                                  fontWeight: FontWeight.w800,
                                  color: textColor,
                                ),
                              ),
                              Text(
                                'Your favourite meals at prices your wallet will love.',
                                style: GoogleFonts.montserrat(
                                  fontSize: scale(13),
                                  fontWeight: FontWeight.w500,
                                  color: textColor.withValues(alpha: 0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: scale(14)),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: scale(12),
                mainAxisSpacing: scale(14),
                childAspectRatio: 1.05,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = _deals[index];
                return _HotDealCard(
                  item: item,
                  onTap: () => context.push('/food/${item.id}'),
                );
              }, childCount: _deals.length),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                scale(24),
                scale(14),
                scale(24),
                scale(96),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: scale(14),
                  vertical: scale(8),
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF33261C)
                      : const Color(0xFFFDE3C0),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  '✨ Your next favourite meal is just around the corner',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: scale(11.5),
                    fontWeight: FontWeight.w600,
                    color: textColor,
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

class _HotDealCard extends StatelessWidget {
  const _HotDealCard({required this.item, required this.onTap});

  final _DealItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: unibiteOrange,
          borderRadius: BorderRadius.circular(scale(16)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  FoodImage(asset: item.image),
                  Positioned(
                    top: scale(8),
                    left: scale(6),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: scale(8),
                        vertical: scale(3),
                      ),
                      decoration: BoxDecoration(
                        color: unibiteShockingRed,
                        borderRadius: BorderRadius.circular(scale(10)),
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
            Padding(
              padding: EdgeInsets.fromLTRB(
                scale(8),
                scale(5),
                scale(8),
                scale(6),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.montserrat(
                      fontSize: scale(12.5),
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: scale(2)),
                  Row(
                    children: [
                      Text(
                        'Rm ${item.dealPrice.toStringAsFixed(2)}',
                        style: GoogleFonts.montserrat(
                          fontSize: scale(12),
                          fontWeight: FontWeight.w800,
                          color: unibitePriceRed,
                        ),
                      ),
                      SizedBox(width: scale(5)),
                      Text(
                        'Rm ${item.originalPrice.toStringAsFixed(2)}',
                        style: GoogleFonts.montserrat(
                          fontSize: scale(10),
                          fontWeight: FontWeight.w600,
                          color: Colors.black54,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        item.distance,
                        style: GoogleFonts.montserrat(
                          fontSize: scale(9.5),
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Icon(
                        Icons.location_on,
                        size: scale(12),
                        color: Colors.black,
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

class _DealItem {
  const _DealItem({
    required this.id,
    required this.name,
    required this.image,
    required this.dealPrice,
    required this.originalPrice,
    required this.distance,
  });

  final String id;
  final String name;
  final String image;
  final double dealPrice;
  final double originalPrice;
  final String distance;
}
