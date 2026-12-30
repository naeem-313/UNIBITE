import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/models/food_category.dart';
import '../../../core/layout/unibite_layout.dart';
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
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.go('/home')),
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextField(
            controller: _searchController,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: (value) => setState(() => _query = value.trim().toLowerCase()),
            decoration: InputDecoration(
              hintText: 'search for restaurant & food',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isEmpty ? null : IconButton(
                onPressed: () { _searchController.clear(); setState(() => _query = ''); },
                icon: const Icon(Icons.close),
              ),
              filled: true,
              fillColor: unibiteSurfaceColor(context),
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none),
            ),
          ),
        ),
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
                    onChanged: (band) => context.push(
                      band == null ? '/filter' : '/filter?band=${band.name}',
                    ),
                  ),
                ),
              if (_query.isEmpty && !vm.isLoading && vm.selectedBand == null)
                SliverToBoxAdapter(child: _Suggestions(onSelect: (value) { _searchController.text = value; setState(() => _query = value.toLowerCase()); })),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              _content(context, vm, _query),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, HomeViewModel vm, String query) {
    if (vm.isLoading) return const _Fill(child: CircularProgressIndicator());
    if (vm.error != null) return _Fill(child: Text(vm.error!));
    final items = vm.items.where((item) => query.isEmpty || item.name.toLowerCase().contains(query) || item.vendor.name.toLowerCase().contains(query) || item.tags.any((tag) => tag.toLowerCase().contains(query))).toList();
    if (items.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.search_off_rounded, size: 54, color: Color(0xFF17579D)),
                const SizedBox(height: 12),
                Text(
                  query.isEmpty ? 'No food found' : 'No food found for “$query”',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                const Text('Try another budget or browse all meals.', textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => vm.loadForBrowse(),
                  icon: const Icon(Icons.restaurant_menu),
                  label: const Text('Show all meals'),
                ),
                TextButton(
                  onPressed: () => context.go('/home'),
                  child: const Text('Back to home'),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      sliver: SliverList.separated(
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final item = items[i];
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

class _Suggestions extends StatelessWidget {
  const _Suggestions({required this.onSelect});
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    const names = ['Nasi Lemak ayam', 'Chicken Chop', 'Ayam Gepuk'];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('You may want to search', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        for (final name in names)
          Padding(padding: const EdgeInsets.only(bottom: 8), child: ActionChip(avatar: const Icon(Icons.north_east, size: 18), label: Text(name), onPressed: () => onSelect(name))),
      ]),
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
