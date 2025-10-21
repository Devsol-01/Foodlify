class LatLng {
  final double lat;
  final double lng;
  const LatLng(this.lat, this.lng);
}

class GeoBounds {
  final LatLng northEast;
  final LatLng southWest;
  const GeoBounds({required this.northEast, required this.southWest});
}
