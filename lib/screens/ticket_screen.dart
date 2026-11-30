import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:lab2_flutter_gui/base/res/styles/app_styles.dart';
import 'package:lab2_flutter_gui/base/utils/app_json.dart';
import 'package:lab2_flutter_gui/base/widgets/app_column_text_layout.dart';
import 'package:lab2_flutter_gui/base/widgets/app_ticket_tabs.dart';
import 'package:lab2_flutter_gui/base/widgets/ticket_view.dart';

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  int _ticketIndex = 0;
  int _statusTab = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    if (args is Map && args['index'] is int) {
      _ticketIndex = args['index'] as int;
    }
  }

  @override
  Widget build(BuildContext context) {
    final safeIndex = _ticketIndex.clamp(0, ticketList.length - 1);
    final ticket = ticketList[safeIndex];
    final isUpcoming = _statusTab == 0;

    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            children: [
              const SizedBox(height: 20),
              Text('Tickets', style: AppStyles.headlineStyle1),
              const SizedBox(height: 20),
              AppTicketTabs(
                key: const Key('ticket-status-tabs'),
                firstTab: 'Upcoming',
                secondTab: 'Previous',
                selectedIndex: _statusTab,
                onChanged: (index) => setState(() => _statusTab = index),
              ),
              const SizedBox(height: 20),
              TicketView(
                ticket: ticket,
                isColor: true,
                isUpcoming: isUpcoming,
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(21),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        AppColumnTextLayout(
                          topText: 'Visa',
                          bottomText: 'Card type',
                          alignment: CrossAxisAlignment.start,
                          isColor: true,
                        ),
                        AppColumnTextLayout(
                          topText: '**** 2468',
                          bottomText: 'Last 4 digits',
                          alignment: CrossAxisAlignment.end,
                          isColor: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const AppColumnTextLayout(
                          topText: 'Alex Morgan',
                          bottomText: 'Passenger',
                          alignment: CrossAxisAlignment.start,
                          isColor: true,
                        ),
                        AppColumnTextLayout(
                          topText: ticket['number'].toString(),
                          bottomText: 'E-ticket',
                          alignment: CrossAxisAlignment.end,
                          isColor: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(color: Color(0xFFE0E0E0)),
                    const SizedBox(height: 12),
                    BarcodeWidget(
                      key: const Key('ticket-barcode'),
                      barcode: Barcode.code128(),
                      data: 'TICKET-${ticket['number']}-${isUpcoming ? 'UP' : 'PREV'}',
                      drawText: false,
                      color: AppStyles.textColor,
                      width: double.infinity,
                      height: 70,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isUpcoming ? 'Show this code at the gate' : 'Completed trip',
                      style: AppStyles.headlineStyle4,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
          Positioned(
            left: 22,
            top: 318,
            child: _sideIndicator(),
          ),
          Positioned(
            right: 22,
            top: 318,
            child: _sideIndicator(),
          ),
        ],
      ),
    );
  }

  Widget _sideIndicator() {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(width: 2, color: AppStyles.textColor),
      ),
      child: CircleAvatar(
        maxRadius: 4,
        backgroundColor: AppStyles.textColor,
      ),
    );
  }
}
