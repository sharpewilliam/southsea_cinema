import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:flutter/material.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:southsea_cinema/database/cinema_db.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const Movie testMovie = Movie(
  id: 'test_movie',
  title: 'The Batman',
  synopsis: 'Batman investigates crime and corruption in Gotham City.',
  ageRating: '15',
  runtime: '2h 56m',
  screeningTime: '19:30',
  ticketPrice: 10.00,
  posterImagePath: 'assets/images/the_batman.jpg',
);

const BasketItem testBasketItem = BasketItem(
  movie: testMovie,
  quantity: 2,
);

void main() {
  setUp(() async {
    sqfliteFfiInit();

    final Database database = await databaseFactoryFfiNoIsolate.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: CinemaDatabase.instance.createTables,
      ),
    );

    CinemaDatabase.instance.setDatabase(database);
    BasketRepository.instance.clear();
  });

  tearDown(() async {
    await CinemaDatabase.instance.close();
  });

  testWidgets('BasketView displays empty message when basket has no items',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: BasketView()));

    expect(find.text('Your basket is empty'), findsOneWidget);
    expect(find.text('Checkout'), findsNothing);
  });

  testWidgets(
    'BasketView renders items and removes item when delete pressed',
    (WidgetTester tester) async {
      BasketRepository.instance.addItem(testBasketItem);

      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      expect(find.text('Your Basket'), findsOneWidget);
      expect(find.text('2 x 10.0'), findsOneWidget);
      expect(find.text('£20.00'), findsWidgets);
      expect(find.text('Checkout'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pump();

      expect(find.text('Your basket is empty'), findsOneWidget);
    },
  );

  testWidgets(
    'BasketView saves a booking when checkout is pressed',
    (WidgetTester tester) async {
      BasketRepository.instance.addItem(testBasketItem);

      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      await tester.tap(find.text('Checkout'));
      await tester.pumpAndSettle();

      final List<Booking> bookings =
          await CinemaDatabase.instance.getAllBookings();

      expect(bookings.length, 1);
      expect(bookings.first.bookingNumber, 1001);
      expect(bookings.first.summary, '2 x The Batman');
      expect(bookings.first.total, 20.00);
      expect(BasketRepository.instance.getItems(), isEmpty);
    },
  );

  testWidgets(
    'BasketView shows the booking number after checkout',
    (WidgetTester tester) async {
      BasketRepository.instance.addItem(testBasketItem);

      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      await tester.tap(find.text('Checkout'));
      await tester.pumpAndSettle();

      expect(
        find.text('Booking 1001 saved successfully!'),
        findsOneWidget,
      );
    },
  );

  testWidgets('Checkout keeps the basket when saving fails', (
    WidgetTester tester,
  ) async {
    BasketRepository.instance.addItem(testBasketItem);

    await tester.runAsync(() async {
      final Database database = await CinemaDatabase.instance.database;
      await database.execute('DROP TABLE bookings');
    });

    await tester.pumpWidget(const MaterialApp(home: BasketView()));
    await tester.runAsync(() async {
      await tester.tap(find.text('Checkout'));
      await tester.pumpAndSettle();
    });
    await tester.pumpAndSettle();

    expect(BasketRepository.instance.getItems().length, 1);
    expect(find.text('2 x 10.0'), findsOneWidget);
    expect(find.text('£20.00'), findsWidgets);
    expect(
      find.textContaining('Could not save your booking'),
      findsOneWidget,
    );
  });

  testWidgets('BasketView shows a message when there are no bookings', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: BasketView()));
    await tester.pumpAndSettle();

    expect(find.text('Past Bookings'), findsOneWidget);
    expect(find.text('No bookings yet'), findsOneWidget);
  });

  testWidgets('BasketView shows saved bookings', (
    WidgetTester tester,
  ) async {
    final Booking booking = Booking(
      bookingNumber: 1001,
      summary: '2 x The Batman',
      total: 20.00,
      date: '04/12/2026 18:30',
    );

    await CinemaDatabase.instance.insertBooking(booking);

    await tester.pumpWidget(const MaterialApp(home: BasketView()));
    await tester.pumpAndSettle();

    expect(find.text('Past Bookings'), findsOneWidget);
    expect(find.text('Booking #1001'), findsOneWidget);
    expect(find.text('2 x The Batman'), findsOneWidget);
    expect(find.text('£20.00'), findsOneWidget);
    expect(find.text('04/12/2026 18:30'), findsOneWidget);
  });
}
