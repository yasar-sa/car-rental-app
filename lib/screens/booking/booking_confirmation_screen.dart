import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/booking_provider.dart';

class BookingConfirmationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final booking = Provider.of<BookingProvider>(context).booking;

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Confirmed')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: booking == null
            ? const Center(child: Text('No booking found'))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Thank you, ${booking.userName}',
                      style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 10),
                  Text('Car: ${booking.car.brand} ${booking.car.name}'),
                  Text('Location: ${booking.location}'),
                  Text(
                      'Dates: ${booking.startDate.toLocal()} - ${booking.endDate.toLocal()}'),
                ],
              ),
      ),
    );
  }
}
