import 'geo_point.dart';

class Vendor {
  const Vendor({
    required this.id,
    required this.name,
    required this.location,
    this.address,
    this.phone,
  });

  final String id;
  final String name;
  final GeoPoint location;
  final String? address;
  final String? phone;
}
