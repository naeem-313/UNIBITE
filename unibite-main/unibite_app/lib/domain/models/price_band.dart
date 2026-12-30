enum PriceBand {
  rm1to10(min: 1, max: 10, label: 'RM 1 – 10', assetFolder: 'rm1_10'),
  rm10to20(min: 11, max: 20, label: 'RM 11 – 20', assetFolder: 'rm10_20'),
  rm20to30(min: 21, max: 30, label: 'RM 21 – 30', assetFolder: 'rm20_30');

  const PriceBand({
    required this.min,
    required this.max,
    required this.label,
    required this.assetFolder,
  });

  final int min;
  final int max;
  final String label;
  final String assetFolder;

  static PriceBand fromPrice(double price) {
    if (price <= 10) return PriceBand.rm1to10;
    if (price <= 20) return PriceBand.rm10to20;
    return PriceBand.rm20to30;
  }

  /// Next higher budget band, or null when this is already the top band.
  PriceBand? get next {
    final i = index + 1;
    return i < PriceBand.values.length ? PriceBand.values[i] : null;
  }
}
