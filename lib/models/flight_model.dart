class FlightModel {
  final String flightNumber;
  final String departureCity;
  final String arrivalCity;
  final String departureTime;
  final String arrivalTime;
  final String departureTimezone;
  final String arrivalTimezone;

  FlightModel({
    required this.flightNumber,
    required this.departureCity,
    required this.arrivalCity,
    required this.departureTime,
    required this.arrivalTime,
    required this.departureTimezone,
    required this.arrivalTimezone,
  });

  // Factory constructor for mock JSON if we were using a real API
  factory FlightModel.fromJson(Map<String, dynamic> json) {
    return FlightModel(
      flightNumber: json['flightNumber'],
      departureCity: json['departureCity'],
      arrivalCity: json['arrivalCity'],
      departureTime: json['departureTime'],
      arrivalTime: json['arrivalTime'],
      departureTimezone: json['departureTimezone'],
      arrivalTimezone: json['arrivalTimezone'],
    );
  }
}
