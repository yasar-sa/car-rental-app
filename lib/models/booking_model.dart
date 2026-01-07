import 'car_model.dart';

class Booking {
  final String userName;
  final String location;
  final DateTime startDate;
  final DateTime endDate;
  final Car car;

  Booking({
    required this.userName,
    required this.location,
    required this.startDate,
    required this.endDate,
    required this.car,
  });
}
