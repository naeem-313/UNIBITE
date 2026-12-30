import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/food_repository.dart';
import '../../../../domain/models/food_item.dart';
import '../../../../domain/models/price_band.dart';
import '../../../core/layout/unibite_layout.dart';
import '../../../core/widgets/food_image.dart';
import '../../../core/widgets/unibite_back_button.dart';
import '../../../core/widgets/unibite_bottom_nav.dart';

class SpinWheelView extends StatefulWidget {
  const SpinWheelView({super.key});

  @override
  State<SpinWheelView> createState() => _SpinWheelViewState();
}

class _SpinWheelViewState extends State<SpinWheelView>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  );
  Animation<double> _rotation = const AlwaysStoppedAnimation(0);
  List<FoodItem> _catalog = const [];
  List<FoodItem> _wheelFoods = const [];
  Map<String, ui.Image> _wheelImages = const {};
  FoodItem? _winner;
  PriceBand? _budget;
  bool _loading = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _loadFoods();
  }

  Future<void> _loadFoods() async {
    try {
      final foods = await context.read<FoodRepository>().getAll();
      if (!mounted) return;
      final options = foods.take(6).toList();
      final images = await _loadImages(options);
      if (!mounted) return;
      setState(() {
        _catalog = foods;
        _wheelFoods = options;
        _wheelImages = images;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  List<FoodItem> get _eligibleFoods => _budget == null
      ? _catalog
      : _catalog.where((food) => food.priceBand == _budget).toList();

  Future<void> _setBudget(PriceBand? band) async {
    final pool = band == null
        ? _catalog
        : _catalog.where((food) => food.priceBand == band).toList();
    final options = pool.take(6).toList();
    setState(() {
      _budget = band;
      _winner = null;
      _wheelFoods = options;
    });
    final images = await _loadImages(options);
    if (mounted) setState(() => _wheelImages = images);
  }

  Future<void> _spin() async {
    final pool = _eligibleFoods;
    if (_busy || pool.isEmpty) return;

    final shuffled = [...pool]..shuffle(math.Random());
    final options = shuffled.take(math.min(6, shuffled.length)).toList();
    final index = math.Random().nextInt(options.length);
    final targetTurns = 5 + (1 - (index + .5) / options.length);
    final images = await _loadImages(options);
    if (!mounted) return;

    setState(() {
      _busy = true;
      _winner = null;
      _wheelFoods = options;
      _wheelImages = images;
      _rotation = Tween<double>(begin: 0, end: targetTurns).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
    });
    _controller.reset();
    await _controller.forward();
    if (!mounted) return;
    setState(() {
      _winner = options[index];
      _busy = false;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return UnibiteCanvas(
      child: Builder(
        builder: (context) {
          final scale = UnibiteLayoutScope.of(context).scale;
          return Stack(
            children: [
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        scale(20),
                        scale(9),
                        scale(20),
                        scale(2),
                      ),
                      child: Row(
                        children: [
                          const UnibiteBackButton(),
                          const Spacer(),
                          Text(
                            'Can’t decide?\nJust Spin.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.montserrat(
                              fontSize: scale(22),
                              height: 1.08,
                              fontWeight: FontWeight.w900,
                              color: Colors.black,
                            ),
                          ),
                          const Spacer(),
                          SizedBox(width: scale(42)),
                        ],
                      ),
                    ),
                    Text(
                      'Let the wheel pick your next\nmeal and discover new flavors',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.montserrat(
                        fontSize: scale(16),
                        height: 1.12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        scale(20),
                        scale(20),
                        scale(20),
                        scale(5),
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'choose your budget',
                          style: GoogleFonts.montserrat(
                            fontSize: scale(11),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    _BudgetChoices(
                      selected: _budget,
                      onChanged: _setBudget,
                      scale: scale,
                    ),
                    Expanded(
                      child: _loading
                          ? const Center(child: CircularProgressIndicator())
                          : _wheelFoods.isEmpty
                          ? Center(
                              child: Text(
                                'No food in this budget yet.',
                                style: TextStyle(fontSize: scale(13)),
                              ),
                            )
                          : SingleChildScrollView(
                              padding: EdgeInsets.fromLTRB(
                                scale(12),
                                scale(6),
                                scale(12),
                                scale(86),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: scale(350),
                                    height: scale(355),
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Positioned(
                                          top: 0,
                                          child: Icon(
                                            Icons.arrow_drop_down,
                                            size: scale(52),
                                            color: unibiteRed,
                                          ),
                                        ),
                                        AnimatedBuilder(
                                          animation: _rotation,
                                          builder: (_, child) =>
                                              Transform.rotate(
                                                angle:
                                                    _rotation.value *
                                                    math.pi *
                                                    2,
                                                child: child,
                                              ),
                                          child: CustomPaint(
                                            size: Size.square(scale(320)),
                                            painter: _FoodWheelPainter(
                                              _wheelFoods,
                                              _wheelImages,
                                            ),
                                          ),
                                        ),
                                        Container(
                                          width: scale(68),
                                          height: scale(68),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFCCCCCC),
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Colors.white,
                                              width: scale(3),
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            'SPIN &\nWIN',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.montserrat(
                                              fontSize: scale(9),
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: scale(5)),
                                  SizedBox(
                                    width: scale(250),
                                    height: scale(49),
                                    child: FilledButton(
                                      onPressed: _busy ? null : _spin,
                                      style: FilledButton.styleFrom(
                                        backgroundColor: unibiteBlue,
                                        foregroundColor: Colors.white,
                                        shape: const StadiumBorder(),
                                      ),
                                      child: Text(
                                        _busy ? 'Spinning…' : 'Spin',
                                        style: GoogleFonts.montserrat(
                                          fontSize: scale(22),
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (_winner case final food?) ...[
                                    SizedBox(height: scale(12)),
                                    Material(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(
                                        scale(14),
                                      ),
                                      child: InkWell(
                                        onTap: () => context.push(
                                          '/food/${food.id}',
                                          extra: food,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          scale(14),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(scale(8)),
                                          child: Row(
                                            children: [
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      scale(9),
                                                    ),
                                                child: SizedBox(
                                                  width: scale(48),
                                                  height: scale(48),
                                                  child: FoodImage(
                                                    asset: food.imageAsset,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: scale(9)),
                                              Expanded(
                                                child: Text(
                                                  '${food.name} · RM ${food.price.toStringAsFixed(2)}',
                                                  style: GoogleFonts.montserrat(
                                                    fontSize: scale(12),
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                              ),
                                              Icon(
                                                Icons.arrow_forward_ios,
                                                size: scale(14),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: scale(15),
                child: const UnibiteBottomNav(activeTab: UnibiteTab.spinWheel),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _BudgetChoices extends StatelessWidget {
  const _BudgetChoices({
    required this.selected,
    required this.onChanged,
    required this.scale,
  });

  final PriceBand? selected;
  final ValueChanged<PriceBand?> onChanged;
  final double Function(double) scale;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: scale(18)),
      child: Row(
        children: [
          for (final band in PriceBand.values) ...[
            if (band != PriceBand.values.first) SizedBox(width: scale(8)),
            ChoiceChip(
              label: Text(band.label.replaceAll(' ', '')),
              selected: selected == band,
              onSelected: (_) => onChanged(selected == band ? null : band),
              labelStyle: TextStyle(
                color: Colors.white,
                fontSize: scale(9),
                fontWeight: FontWeight.w700,
              ),
              backgroundColor: unibiteBlue,
              selectedColor: unibiteOrange,
              side: BorderSide.none,
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.symmetric(horizontal: scale(6)),
            ),
          ],
        ],
      ),
    );
  }
}

class _FoodWheelPainter extends CustomPainter {
  const _FoodWheelPainter(this.foods, this.images);

  final List<FoodItem> foods;
  final Map<String, ui.Image> images;
  static const _colors = [
    Color(0xFFF7B934),
    Color(0xFF187C76),
    Color(0xFFD73C23),
    Color(0xFF145A89),
    Color(0xFFF07824),
    Color(0xFF559A71),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (foods.isEmpty) return;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide / 2;
    final sweep = math.pi * 2 / foods.length;
    for (var i = 0; i < foods.length; i++) {
      final start = -math.pi / 2 + i * sweep;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        sweep,
        true,
        Paint()..color = _colors[i % _colors.length],
      );
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        sweep,
        true,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      final angle = start + sweep / 2;
      final image = images[foods[i].imageAsset];
      if (image != null) {
        final sectorPath = Path()
          ..moveTo(0, 0)
          ..lineTo(radius * math.cos(-sweep / 2), radius * math.sin(-sweep / 2))
          ..arcTo(
            Rect.fromCircle(center: Offset.zero, radius: radius),
            -sweep / 2,
            sweep,
            false,
          )
          ..close();
        canvas.save();
        canvas.translate(center.dx, center.dy);
        canvas.rotate(angle);
        canvas.clipPath(sectorPath);
        final imageRect = Rect.fromLTWH(
          radius * .18,
          -radius * .34,
          radius * .86,
          radius * .68,
        );
        canvas.drawImageRect(
          image,
          Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
          imageRect,
          Paint()..filterQuality = FilterQuality.medium,
        );
        canvas.drawRect(
          imageRect,
          Paint()..color = Colors.black.withValues(alpha: .30),
        );
        final itemLabel = TextPainter(
          text: TextSpan(
            text: foods[i].name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              shadows: [Shadow(color: Colors.black87, blurRadius: 4)],
            ),
          ),
          textDirection: TextDirection.ltr,
          maxLines: 2,
          textAlign: TextAlign.center,
        )..layout(maxWidth: radius * .72);
        itemLabel.paint(
          canvas,
          Offset(radius * .60 - itemLabel.width / 2, -itemLabel.height / 2),
        );
        canvas.restore();
      }
      if (image == null) {
        final position =
            center +
            Offset(
              math.cos(angle) * radius * .64,
              math.sin(angle) * radius * .64,
            );
        final label = TextPainter(
          text: TextSpan(
            text: foods[i].name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              shadows: [Shadow(color: Colors.black87, blurRadius: 4)],
            ),
          ),
          textDirection: TextDirection.ltr,
          maxLines: 2,
          textAlign: TextAlign.center,
        )..layout(maxWidth: radius * .64);
        canvas.save();
        canvas.translate(position.dx, position.dy);
        canvas.rotate(angle + math.pi / 2);
        label.paint(canvas, Offset(-label.width / 2, -label.height / 2));
        canvas.restore();
      }
    }
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = const Color(0xFF7E4B29)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );
  }

  @override
  bool shouldRepaint(covariant _FoodWheelPainter oldDelegate) =>
      oldDelegate.foods != foods || oldDelegate.images != images;
}

Future<Map<String, ui.Image>> _loadImages(List<FoodItem> foods) async {
  final images = <String, ui.Image>{};
  for (final food in foods) {
    try {
      final data = await rootBundle.load(food.imageAsset);
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      images[food.imageAsset] = frame.image;
    } catch (_) {
      // Keep the colored labeled slice if a catalog image cannot be decoded.
    }
  }
  return images;
}
