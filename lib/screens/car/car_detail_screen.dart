import 'package:flutter/material.dart';
import '../../models/car_model.dart';

class CarDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final car = ModalRoute.of(context)!.settings.arguments as Car;

    return Scaffold(
      appBar: AppBar(title: const Text('Car Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${car.brand} ${car.name}',
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Text('Seats: ${car.seats}'),
            Text('Price: ₹${car.pricePerDay} / day'),
            Text('Availability: ${car.available ? "Available" : "Not Available"}'),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/booking',
                  arguments: car,
                );
              },
              child: const Text('Book Now'),
            )
          ],
        ),
      ),
    );
  }
}
