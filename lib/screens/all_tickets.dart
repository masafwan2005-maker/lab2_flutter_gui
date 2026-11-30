import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';
import 'package:lab2_flutter_gui/base/utils/app_json.dart';
import 'package:lab2_flutter_gui/base/utils/app_routes.dart';
import 'package:lab2_flutter_gui/base/widgets/ticket_view.dart';

class AllTickets extends StatelessWidget {
  const AllTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('all-tickets'),
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        title: const Text('All Tickets'),
        backgroundColor: AppStyles.bgColor,
        elevation: 0,
        foregroundColor: AppStyles.textColor,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: ticketList.map((ticket) {
          final index = ticketList.indexOf(ticket);
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.ticketScreen,
                arguments: {'index': index},
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: TicketView(ticket: ticket, wholeScreen: true),
            ),
          );
        }).toList(),
      ),
    );
  }
}
