import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/bottom_navbar.dart';
import 'package:lab2_flutter_gui/base/utils/app_routes.dart';
import 'package:lab2_flutter_gui/screens/all_tickets.dart';
import 'package:lab2_flutter_gui/screens/hotel_detail.dart';
import 'package:lab2_flutter_gui/screens/hotel_grid_view.dart';
import 'package:lab2_flutter_gui/screens/ticket_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const BottomNavBar(),
        AppRoutes.allTickets: (context) => const AllTickets(),
        AppRoutes.ticketScreen: (context) => const TicketScreen(),
        AppRoutes.hotelGrid: (context) => const HotelGridView(),
        AppRoutes.hotelDetail: (context) => const HotelDetail(),
      },
    );
  }
}
