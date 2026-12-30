import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../domain/models/food_item.dart';
import '../../../core/format.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/settings/app_settings_view_model.dart';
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
  bool _localFavorite = true;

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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final item = widget.item;
    final settings = context.watch<AppSettingsViewModel?>();
    final isFav = settings != null
        ? settings.isFavourite(item.id)
        : _localFavorite;

    return Stack(
      children: [
        // Cream-to-warm-orange bottom gradient matching FOOD 1.png / FOOD 2.png
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isDark
                    ? [unibiteDarkBg, unibiteDarkBg, const Color(0xFF5A3714)]
                    : [unibiteBg, unibiteBg, unibiteOrange],
                stops: const [0.0, 0.72, 1.0],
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
                // Large food hero image with back button overlaid
                SizedBox(
                  height: scale(350),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      FoodImage(asset: item.imageAsset),
                      Positioned(
                        top: scale(45),
                        left: scale(22),
                        child: UnibiteBackButton(
                          onTap: () => context.canPop()
                              ? context.pop()
                              : context.go('/home'),
                        ),
                      ),
                    ],
                  ),
                ),
                // Content area
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    scale(22),
                    scale(20),
                    scale(22),
                    scale(100),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: GoogleFonts.montserrat(
                                    fontSize: scale(26),
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.5,
                                    height: 1.12,
                                    color: textColor,
                                  ),
                                ),
                                SizedBox(height: scale(6)),
                                Text(
                                  formatRm(item.price),
                                  style: GoogleFonts.montserrat(
                                    fontSize: scale(21),
                                    fontWeight: FontWeight.w900,
                                    color: unibiteOrange,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: scale(12)),
                          GestureDetector(
                            onTap: () {
                              if (settings != null) {
                                settings.toggleFavourite(item.id);
                              } else {
                                setState(
                                  () => _localFavorite = !_localFavorite,
                                );
                              }
                            },
                            child: Padding(
                              padding: EdgeInsets.only(top: scale(6)),
                              child: Icon(
                                isFav ? Icons.favorite : Icons.favorite_border,
                                color: const Color(0xFFE53935),
                                size: scale(32),
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (item.description != null &&
                          item.description!.isNotEmpty) ...[
                        SizedBox(height: scale(12)),
                        Text(
                          item.description!,
                          style: GoogleFonts.montserrat(
                            fontSize: scale(15),
                            fontWeight: FontWeight.w500,
                            height: 1.45,
                            color: textColor.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                      SizedBox(height: scale(34)),
                      // Vendor name
                      Text(
                        item.vendor.name,
                        style: GoogleFonts.montserrat(
                          fontSize: scale(21),
                          fontWeight: FontWeight.w800,
                          color: textColor,
                        ),
                      ),
                      SizedBox(height: scale(12)),
                      // Distance on left, Rating on right
                      Row(
                        children: [
                          Text(
                            formatDistance(item.distanceMeters),
                            style: GoogleFonts.montserrat(
                              fontSize: scale(17),
                              fontWeight: FontWeight.w900,
                              color: textColor,
                            ),
                          ),
                          SizedBox(width: scale(8)),
                          Icon(
                            Icons.location_on,
                            size: scale(22),
                            color: textColor,
                          ),
                          const Spacer(),
                          Text(
                            'Rating',
                            style: GoogleFonts.montserrat(
                              fontSize: scale(14.5),
                              fontWeight: FontWeight.w800,
                              color: textColor,
                            ),
                          ),
                          SizedBox(width: scale(10)),
                          Icon(
                            Icons.star,
                            size: scale(22),
                            color: const Color(0xFFFFB300),
                          ),
                          SizedBox(width: scale(6)),
                          Text(
                            item.rating.toStringAsFixed(1),
                            style: GoogleFonts.montserrat(
                              fontSize: scale(17),
                              fontWeight: FontWeight.w900,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: scale(38)),
                      // Blue "See Location" CTA pill button
                      Center(
                        child: SizedBox(
                          width: scale(330),
                          height: scale(52),
                          child: Material(
                            color: unibiteBlue,
                            borderRadius: BorderRadius.circular(50),
                            elevation: 4,
                            shadowColor: Colors.black.withValues(alpha: 0.25),
                            child: InkWell(
                              onTap: _openMap,
                              borderRadius: BorderRadius.circular(50),
                              child: Center(
                                child: Text(
                                  'See Location',
                                  style: GoogleFonts.montserrat(
                                    fontSize: scale(19),
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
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
