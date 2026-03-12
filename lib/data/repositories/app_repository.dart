import '../models/models.dart';

class AppRepository {
  const AppRepository._();

  static List<FlightModel> get departures => const [
        FlightModel(
          flightCode: 'SQ 321',
          origin: 'Singapore',
          destination: 'San Francisco',
          date: '27 Aug 2022 13:22',
          time: '13:22',
          gate: 'Gate 1C',
          status: 'On Time',
        ),
        FlightModel(
          flightCode: 'SQ 025',
          origin: 'Singapore',
          destination: 'New York',
          date: '27 Aug 2022 14:11',
          time: '14:11',
          gate: 'Gate 2B',
          status: 'Boarding',
        ),
        FlightModel(
          flightCode: 'CX 714',
          origin: 'Singapore',
          destination: 'London',
          date: '27 Aug 2022 15:00',
          time: '15:00',
          gate: 'Gate 1A',
          status: 'On Time',
        ),
        FlightModel(
          flightCode: 'EK 432',
          origin: 'Singapore',
          destination: 'Dubai',
          date: '27 Aug 2022 16:30',
          time: '16:30',
          gate: 'Gate 3C',
          status: 'Delayed',
        ),
      ];

  static List<AmenityChip> get amenities => const [
        AmenityChip(label: 'Shopping', icon: '🛍'),
        AmenityChip(label: 'Gates', icon: '🚪'),
        AmenityChip(label: 'ATM', icon: '💳'),
        AmenityChip(label: 'Dining', icon: '🍽'),
        AmenityChip(label: 'Lounge', icon: '🛋'),
        AmenityChip(label: 'Taxi', icon: '🚕'),
      ];
}