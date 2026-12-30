import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/food_repository.dart';
import '../../../../domain/models/food_item.dart';
import '../../../../domain/models/price_band.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/food_image.dart';
import '../../../core/widgets/unibite_back_button.dart';

/// Dark-themed budget filter screen matching filter all / 1-10 / 11-20 / 21-30.
class FilterBudgetView extends StatefulWidget {
  const FilterBudgetView({super.key, this.initialBand});

  final PriceBand? initialBand;

  @override
  State<FilterBudgetView> createState() => _FilterBudgetViewState();
}

class _FilterBudgetViewState extends State<FilterBudgetView> {
  PriceBand? _selectedBand;

  @override
  void initState() {
    super.initState();
    _selectedBand = widget.initialBand;
  }

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(
      backgroundColor: unibiteFilterDarkBg,
      child: _FilterBody(
        selectedBand: _selectedBand,
        onSelectBand: (band) => setState(() => _selectedBand = band),
      ),
    );
  }
}

class _FilterBody extends StatelessWidget {
  const _FilterBody({required this.selectedBand, required this.onSelectBand});

  final PriceBand? selectedBand;
  final ValueChanged<PriceBand?> onSelectBand;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    final repo = context.read<FoodRepository>();

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              scale(22),
              scale(16),
              scale(22),
              scale(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UnibiteBackButton(
                  onTap: () =>
                      context.canPop() ? context.pop() : context.go('/home'),
                ),
                SizedBox(height: scale(18)),
                Text(
                  'Affordable bites near campus',
                  style: GoogleFonts.montserrat(
                    fontSize: scale(23),
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: scale(16)),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: [
                      _FilterChipPill(
                        label: 'All',
                        selected: selectedBand == null,
                        onTap: () => onSelectBand(null),
                      ),
                      SizedBox(width: scale(8)),
                      _FilterChipPill(
                        label: 'RM1 - RM10',
                        selected: selectedBand == PriceBand.rm1to10,
                        onTap: () => onSelectBand(PriceBand.rm1to10),
                      ),
                      SizedBox(width: scale(8)),
                      _FilterChipPill(
                        label: 'RM11 - RM20',
                        selected: selectedBand == PriceBand.rm10to20,
                        onTap: () => onSelectBand(PriceBand.rm10to20),
                      ),
                      SizedBox(width: scale(8)),
                      _FilterChipPill(
                        label: 'RM21 - RM30',
                        selected: selectedBand == PriceBand.rm20to30,
                        onTap: () => onSelectBand(PriceBand.rm20to30),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<FoodItem>>(
              future: repo.getByBand(selectedBand),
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
                      'No meals in this budget range',
                      style: GoogleFonts.montserrat(
                        color: Colors.white70,
                        fontSize: scale(15),
                      ),
                    ),
                  );
                }
                return ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    scale(14),
                    scale(4),
                    scale(14),
                    scale(28),
                  ),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => SizedBox(height: scale(12)),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _DarkFoodCard(
                      item: item,
                      onTap: () =>
                          context.push('/food/${item.id}', extra: item),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return Material(
      color: selected ? unibiteFilterPillSelected : unibiteFilterPillBg,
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
              fontSize: scale(12.5),
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class _DarkFoodCard extends StatelessWidget {
  const _DarkFoodCard({required this.item, required this.onTap});

  final FoodItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scale = UnibiteLayoutScope.of(context).scale;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: scale(104),
        decoration: BoxDecoration(
          color: unibiteFilterCardBg,
          borderRadius: BorderRadius.circular(scale(18)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(scale(18)),
              child: SizedBox(
                width: scale(134),
                height: scale(104),
                child: FoodImage(asset: item.imageAsset),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  scale(14),
                  scale(10),
                  scale(14),
                  scale(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.montserrat(
                            fontSize: scale(17),
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: scale(3)),
                        Text(
                          item.vendor.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.montserrat(
                            fontSize: scale(13),
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Rm ${item.price.toStringAsFixed(2)}',
                          style: GoogleFonts.montserrat(
                            fontSize: scale(14.5),
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFFFF3D00),
                          ),
                        ),
                        Text(
                          _formatDist(item.distanceMeters),
                          style: GoogleFonts.montserrat(
                            fontSize: scale(13),
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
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

  String _formatDist(int meters) {
    if (meters >= 1000) {
      final km = meters / 1000;
      if (km == km.toInt()) return '${km.toInt()} Km';
      return '${km.toStringAsFixed(1)} Km';
    }
    return '$meters m';
  }
}
