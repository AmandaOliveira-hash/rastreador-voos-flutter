import 'dart:async';
import '../models/flight_model.dart';

class MockFlightApi {
  // Simulated database
  final List<FlightModel> _flights = [
    FlightModel(
      flightNumber: 'GOL1234',
      departureCity: 'São Paulo (GRU)',
      arrivalCity: 'Rio de Janeiro (SDU)',
      departureTime: '08:00',
      arrivalTime: '09:00',
      departureTimezone: 'UTC-3',
      arrivalTimezone: 'UTC-3',
    ),
    FlightModel(
      flightNumber: 'LATAM777',
      departureCity: 'Nova York (JFK)',
      arrivalCity: 'Londres (LHR)',
      departureTime: '22:00',
      arrivalTime: '10:00',
      departureTimezone: 'EST',
      arrivalTimezone: 'GMT',
    ),
    FlightModel(
      flightNumber: 'AZUL987',
      departureCity: 'Campinas (VCP)',
      arrivalCity: 'Lisboa (LIS)',
      departureTime: '18:30',
      arrivalTime: '08:15',
      departureTimezone: 'BRT',
      arrivalTimezone: 'WET',
    ),
  ];

  Future<FlightModel?> searchFlight(String flightNumber) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    try {
      final flight = _flights.firstWhere(
        (f) => f.flightNumber.toUpperCase() == flightNumber.toUpperCase(),
      );
      return flight;
    } catch (e) {
      // firstWhere throws StateError if no element is found
      return null;
    }
  }
}
