import 'package:flutter/material.dart';

import '../models/booking_model.dart';

class BookingProvider with ChangeNotifier {
  Booking? _booking;

  Booking? get booking => _booking;

  void confirmBooking(Booking booking) {
    _booking = booking;
    notifyListeners();
  }
}
