class FlightModel {
  final String flightCode;
  final String origin;
  final String destination;
  final String date;
  final String time;
  final String gate;
  final String status;

  const FlightModel({
    required this.flightCode,
    required this.origin,
    required this.destination,
    required this.date,
    required this.time,
    required this.gate,
    required this.status,
  });
}

class ServiceModel {
  final String title;
  final String iconLabel;
  final int bgColor;
  final int iconColor;
  final bool isLarge;

  const ServiceModel({
    required this.title,
    required this.iconLabel,
    required this.bgColor,
    required this.iconColor,
    this.isLarge = false,
  });
}

class AmenityChip {
  final String label;
  final String icon;

  const AmenityChip({required this.label, required this.icon});
}

class MapPointModel {
  final String name;
  final String type;
  final double x;
  final double y;

  const MapPointModel({
    required this.name,
    required this.type,
    required this.x,
    required this.y,
  });
}