import 'package:flutter/material.dart';
import '../models/car_model.dart';

class CarCard extends StatelessWidget {
  final Car car;

  const CarCard({required this.car});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text('${car.brand} ${car.name}'),
        subtitle: Text('₹${car.pricePerDay} / day'),
        trailing: const Icon(Icons.arrow_forward),
        onTap: () {
          Navigator.pushNamed(
            context,
            '/car-detail',
            arguments: car,
          );
        },
      ),
    );
  }
}
