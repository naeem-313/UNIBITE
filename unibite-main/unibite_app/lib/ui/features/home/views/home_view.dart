import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/models/food_category.dart';
import '../../../core/widgets/food_card.dart';
import '../../../core/widgets/price_band_chip_row.dart';
import '../view_models/home_view_model.dart';

import '../../../../domain/models/price_band.dart';

class HomeView extends StatefulWidget {
  const HomeView({
    super.key,
    required this.viewModel,
    this.category,
    this.band,
  });

  final HomeViewModel viewModel;
  final FoodCategory? category;
  final PriceBand? band;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => widget.viewModel.loadForBrowse(
        category: widget.category,
        band: widget.band,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
        title: Text(vm.category?.label ?? 'Browse'),
      ),
      body: ListenableBuilder(
        listenable: vm,
        builder: (context, _) => RefreshIndicator(
          onRefresh: vm.load,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              const _Header(),
              if (vm.category == null)
                SliverToBoxAdapter(
                  child: PriceBandChipRow(
                    selected: vm.selectedBand,
                    onChanged: vm.setBand,
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              _content(vm),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(HomeViewModel vm) {
    if (vm.isLoading) return const _Fill(child: CircularProgressIndicator());
    if (vm.error != null) return _Fill(child: Text(vm.error!));
    if (vm.items.isEmpty) {
      return const _Fill(child: Text('No food found in this range.'));
    }
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      sliver: SliverList.separated(
        itemCount: vm.items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final item = vm.items[i];
          return FoodCard(
            item: item,
            distanceKm: vm.distanceTo(item),
            onTap: () => context.push('/food/${item.id}', extra: item),
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Text(
          'Affordable bites near campus',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _Fill extends StatelessWidget {
  const _Fill({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      SliverFillRemaining(hasScrollBody: false, child: Center(child: child));
}
