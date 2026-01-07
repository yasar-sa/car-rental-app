import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Providers
import 'providers/auth_provider.dart';
import 'providers/car_provider.dart';
import 'providers/booking_provider.dart';

// Screens
import 'screens/login/login_screen.dart';
import 'screens/car/car_list_screen.dart';
import 'screens/car/car_detail_screen.dart';
import 'screens/booking/booking_form_screen.dart';
import 'screens/booking/booking_confirmation_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CarProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Car Rental App',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.blue,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => LoginScreen(),
          '/cars': (context) => CarListScreen(),
          '/car-detail': (context) => CarDetailScreen(),
          '/booking': (context) => BookingFormScreen(),
          '/confirmation': (context) => BookingConfirmationScreen(),
        },
      ),
    );
  }
}
