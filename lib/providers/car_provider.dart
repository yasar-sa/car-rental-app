import 'package:flutter/material.dart';

import '../models/car_model.dart';
import '../utils/mock_data.dart';

class CarProvider with ChangeNotifier {
  List<Car> get cars => mockCars;
}
