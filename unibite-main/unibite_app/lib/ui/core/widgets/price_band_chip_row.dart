import 'package:flutter/material.dart';

import '../../../domain/models/price_band.dart';

class PriceBandChipRow extends StatelessWidget {
  const PriceBandChipRow({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final PriceBand? selected;
  final ValueChanged<PriceBand?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          ChoiceChip(
            label: const Text('All'),
            selected: selected == null,
            onSelected: (_) => onChanged(null),
          ),
          for (final band in PriceBand.values) ...[
            const SizedBox(width: 8),
            ChoiceChip(
              label: Text(band.label),
              selected: selected == band,
              onSelected: (_) => onChanged(band),
            ),
          ],
        ],
      ),
    );
  }
}
