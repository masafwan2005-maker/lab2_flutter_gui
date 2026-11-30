import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:lab2_flutter_gui/base/bottom_navbar.dart';
import 'package:lab2_flutter_gui/base/utils/app_routes.dart';
import 'package:lab2_flutter_gui/main.dart';

void main() {
  testWidgets('Home shows booking title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Book Tickets'), findsOneWidget);
  });

  testWidgets('Search tabs switch between flights and hotels', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await _openSearch(tester);

    expect(find.text('What are\nyou looking for?'), findsOneWidget);
    expect(find.text('Departure'), findsOneWidget);
    expect(find.text('Find Tickets'), findsOneWidget);
    expect(find.text('London'), findsOneWidget);

    await tester.tap(find.text('Hotels'));
    await tester.pumpAndSettle();

    expect(find.text('City'), findsOneWidget);
    expect(find.text('Check-in date'), findsOneWidget);
    expect(find.text('Find Hotels'), findsOneWidget);
  });

  testWidgets('Find Tickets opens every flight, then a pass with payment and barcode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await _openSearch(tester);

    await tester.tap(find.text('Find Tickets'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('all-tickets')), findsOneWidget);
    expect(find.text('DXB'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('all-tickets')),
        matching: find.text('NYC'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tickets'), findsOneWidget);
    expect(find.text('Visa'), findsOneWidget);
    expect(find.text('**** 2468'), findsOneWidget);
    expect(find.byKey(const Key('ticket-barcode')), findsOneWidget);

    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();
    expect(find.text('Completed trip'), findsOneWidget);
  });

  testWidgets('Home limits flights and View all opens the full list', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('DXB'), findsNothing);

    await tester.tap(find.text('View all').first);
    await tester.pumpAndSettle();

    expect(find.text('All Tickets'), findsOneWidget);
    expect(find.text('DXB'), findsOneWidget);
    expect(find.text('PAR'), findsOneWidget);
  });

  testWidgets('Ticket route receives the tapped flight index', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    final context = tester.element(find.byType(BottomNavBar));
    Navigator.of(context).pushNamed(AppRoutes.ticketScreen, arguments: {'index': 1});
    await tester.pumpAndSettle();

    expect(find.text('SH'), findsOneWidget);
    expect(find.text('45'), findsWidgets);
  });

  testWidgets('Hotel grid opens the matching detail from its index', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await _openSearch(tester);
    await tester.tap(find.text('Hotels'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Find Hotels'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('hotel-grid')), findsOneWidget);
    expect(find.text('Open Space'), findsOneWidget);
    expect(find.text('Tallest Building'), findsOneWidget);

    await tester.ensureVisible(find.text('City Lights'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('City Lights'));
    await tester.pumpAndSettle();

    expect(find.text('About this stay'), findsOneWidget);
    expect(find.text('Features'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    expect(find.text('Times Square and Central Park at your door.'), findsOneWidget);

    await tester.tap(find.byKey(const Key('hotel-back')));
    await tester.pumpAndSettle();
    expect(find.text('Hotels'), findsWidgets);
  });
}

Future<void> _openSearch(WidgetTester tester) async {
  await tester.tap(
    find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.byIcon(FluentIcons.search_24_regular),
    ),
  );
  await tester.pumpAndSettle();
}
