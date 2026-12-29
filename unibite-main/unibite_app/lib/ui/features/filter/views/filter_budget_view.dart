import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/food_image.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';
import '../../../core/widgets/unibite_screen_shell.dart';

class FilterBudgetView extends StatelessWidget {
  const FilterBudgetView({super.key});

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: const _FilterBody());
  }
}

class _FilterBody extends StatelessWidget {
  const _FilterBody();

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;

    return UnibiteScreenShell(
      activeTab: UnibiteTab.filter,
      title: 'FILTER BUDGET',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: scale(35)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: scale(25)),
            child: Text(
              'Filter meals based on your budget',
              style: GoogleFonts.inter(
                fontSize: scale(16),
                fontWeight: FontWeight.w900,
                color: Colors.black,
              ),
            ),
          ),
          SizedBox(height: scale(15)),
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: scale(25)),
              children: [
                _BudgetCard(
                  imageAsset: 'assets/food/rm1_10/nasi_lemak_ayam.png',
                  minText: 'RM 1',
                  maxText: 'RM10',
                  onTap: () => context.push('/budget_meals?band=rm1to10'),
                ),
                SizedBox(height: scale(20)),
                _BudgetCard(
                  imageAsset: 'assets/food/rm10_20/shawarma.jpeg',
                  minText: 'RM 10',
                  maxText: 'RM 20',
                  onTap: () => context.push('/budget_meals?band=rm10to20'),
                ),
                SizedBox(height: scale(20)),
                _BudgetCard(
                  imageAsset: 'assets/food/rm20_30/lamb_chop.jpeg',
                  minText: 'RM 20',
                  maxText: 'RM 30',
                  onTap: () => context.push('/budget_meals?band=rm20to30'),
                ),
                SizedBox(height: scale(100)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CurvedRightClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(size.width - 30, 0);
    path.quadraticBezierTo(
      size.width,
      size.height / 2,
      size.width - 30,
      size.height,
    );
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CurvedRightClipper oldClipper) => false;
}

class _BudgetCard extends StatelessWidget {
  const _BudgetCard({
    required this.imageAsset,
    required this.minText,
    required this.maxText,
    required this.onTap,
  });

  final String imageAsset;
  final String minText;
  final String maxText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: scale(150),
        decoration: BoxDecoration(
          color: const Color(0xFFD9D9D9),
          borderRadius: BorderRadius.circular(scale(35)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              offset: Offset(0, scale(4)),
              blurRadius: scale(8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            Expanded(
              flex: 12,
              child: ClipPath(
                clipper: CurvedRightClipper(),
                child: SizedBox.expand(child: FoodImage(asset: imageAsset)),
              ),
            ),
            Expanded(
              flex: 8,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      minText,
                      style: GoogleFonts.archivoBlack(
                        fontSize: scale(25),
                        height: 1,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      '-',
                      style: GoogleFonts.archivoBlack(
                        fontSize: scale(22),
                        height: 1,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      maxText,
                      style: GoogleFonts.archivoBlack(
                        fontSize: scale(25),
                        height: 1,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
