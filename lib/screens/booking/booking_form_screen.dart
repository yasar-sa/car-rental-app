import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/car_model.dart';
import '../../models/booking_model.dart';
import '../../providers/booking_provider.dart';

class BookingFormScreen extends StatefulWidget {
  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final nameController = TextEditingController();
  final locationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final car = ModalRoute.of(context)!.settings.arguments as Car;

    return Scaffold(
      appBar: AppBar(title: const Text('Booking Form')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: locationController,
              decoration: const InputDecoration(labelText: 'Pickup Location'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final booking = Booking(
                  userName: nameController.text,
                  location: locationController.text,
                  startDate: DateTime.now(),
                  endDate: DateTime.now().add(const Duration(days: 2)),
                  car: car,
                );

                Provider.of<BookingProvider>(context, listen: false)
                    .confirmBooking(booking);

                Navigator.pushNamed(context, '/confirmation');
              },
              child: const Text('Confirm Booking'),
            )
          ],
        ),
      ),
    );
  }
}
