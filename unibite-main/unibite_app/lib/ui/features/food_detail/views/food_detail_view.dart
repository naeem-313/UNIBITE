import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../domain/models/food_item.dart';
import '../../../core/format.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/food_image.dart';
import '../../../core/widgets/unibite_back_button.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';

class FoodDetailView extends StatefulWidget {
  const FoodDetailView({super.key, required this.item});

  final FoodItem item;

  @override
  State<FoodDetailView> createState() => _FoodDetailViewState();
}

class _FoodDetailViewState extends State<FoodDetailView> {
  bool _favorite = true;

  Future<void> _openMap() async {
    final loc = widget.item.vendor.location;
    final uri = Uri.parse(
      'https://maps.google.com/?q=${loc.latitude},${loc.longitude}',
    );
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not open map')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(child: Builder(builder: (context) => _body(context)));
  }

  Widget _body(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final item = widget.item;

    return Stack(
      children: [
        // Screen background gradient matching mockups (cream at top, warm orange at bottom)
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  unibiteBg,
                  unibiteBg,
                  Color(0xFFFF9D14), // unibiteOrange
                ],
                stops: [0.0, 0.45, 1.0],
              ),
            ),
          ),
        ),
        SafeArea(
          top: false,
          bottom: false,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top section: large food image with buttons overlaid
                SizedBox(
                  height: scale(360),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      FoodImage(asset: item.imageAsset),
                      Positioned(
                        top: scale(45),
                        left: scale(25),
                        child: UnibiteBackButton(
                          onTap: () => context.canPop()
                              ? context.pop()
                              : context.go('/home'),
                        ),
                      ),
                      Positioned(
                        top: scale(45),
                        right: scale(25),
                        child: GestureDetector(
                          onTap: _openMap,
                          child: Icon(
                            Icons.map_outlined,
                            size: scale(32),
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Content area
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: scale(25),
                    vertical: scale(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title, Price on left, Favorite heart toggle on right
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name.toUpperCase(),
                                  style: GoogleFonts.archivoBlack(
                                    fontSize: scale(28),
                                    letterSpacing: -1.0,
                                    height: 1.1,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: scale(8)),
                                Text(
                                  formatRm(item.price),
                                  style: GoogleFonts.archivoBlack(
                                    fontSize: scale(22),
                                    color: const Color(0xFFFF9D14),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: scale(16)),
                          GestureDetector(
                            onTap: () => setState(() => _favorite = !_favorite),
                            child: Icon(
                              _favorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: const Color(
                                0xFFE53935,
                              ), // Solid red favorite heart
                              size: scale(32),
                            ),
                          ),
                        ],
                      ),
                      // Description
                      if (item.description != null &&
                          item.description!.isNotEmpty) ...[
                        SizedBox(height: scale(18)),
                        Text(
                          item.description!,
                          style: GoogleFonts.inter(
                            fontSize: scale(16),
                            fontWeight: FontWeight.w600,
                            height: 1.45,
                            color: Colors.black,
                          ),
                        ),
                      ],
                      SizedBox(height: scale(36)),
                      // Vendor name
                      Text(
                        item.vendor.name.toUpperCase(),
                        style: GoogleFonts.archivoBlack(
                          fontSize: scale(22),
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: scale(12)),
                      // Distance row
                      Row(
                        children: [
                          Text(
                            formatDistance(item.distanceMeters),
                            style: GoogleFonts.archivoBlack(
                              fontSize: scale(18),
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: scale(8)),
                          Icon(
                            Icons.location_on,
                            size: scale(22),
                            color: Colors.black,
                          ),
                        ],
                      ),
                      SizedBox(height: scale(12)),
                      // Rating row
                      Row(
                        children: [
                          Text(
                            'Rating',
                            style: GoogleFonts.inter(
                              fontSize: scale(16),
                              fontWeight: FontWeight.w800,
                              color: Colors.black,
                            ),
                          ),
                          SizedBox(width: scale(12)),
                          Icon(
                            Icons.star,
                            size: scale(22),
                            color: const Color(0xFFFFB300), // Gold/amber star
                          ),
                          SizedBox(width: scale(6)),
                          Text(
                            item.rating.toStringAsFixed(1),
                            style: GoogleFonts.archivoBlack(
                              fontSize: scale(18),
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: scale(110)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Positioned bottom nav
        Positioned(
          left: 0,
          right: 0,
          bottom: scale(15),
          child: const UnibiteBottomNav(activeTab: UnibiteTab.none),
        ),
      ],
    );
  }
}
