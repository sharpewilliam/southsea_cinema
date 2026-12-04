import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/database/cinema_db.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';

void main() {
  setUp(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    final Database database = await databaseFactoryFfiNoIsolate.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: CinemaDatabase.instance.createTables,
      ),
    );
    CinemaDatabase.instance.setDatabase(database);
  });

  tearDown(() async {
    await CinemaDatabase.instance.close();
  });

  Booking buildBooking(int bookingNumber, String summary, double total) {
    return Booking(
      bookingNumber: bookingNumber,
      summary: summary,
      total: total,
      date: '01/01/2026 10:00',
    );
  }

  test('A booking can be saved and read back', () async {
    final int id = await CinemaDatabase.instance.insertBooking(
      buildBooking(
          1001, '1 x The Lord of the Rings: The Return of the King', 12.50),
    );

    expect(id, greaterThan(0));

    final List<Booking> bookings =
        await CinemaDatabase.instance.getAllBookings();

    expect(bookings.length, 1);
    expect(bookings[0].id, id);
    expect(bookings[0].bookingNumber, 1001);
    expect(
      bookings[0].summary,
      '1 x The Lord of the Rings: The Return of the King',
    );
    expect(bookings[0].total, 12.50);
  });

  test('The next booking number increases from the highest number', () async {
    expect(
      await CinemaDatabase.instance.getNextBookingNumber(),
      1001,
    );

    await CinemaDatabase.instance.insertBooking(
      buildBooking(1005, '1 x The Lord of the Rings: The Two Towers', 12.50),
    );

    expect(
      await CinemaDatabase.instance.getNextBookingNumber(),
      1006,
    );
  });

  test('Bookings are shown with the highest number first', () async {
    await CinemaDatabase.instance.insertBooking(
      buildBooking(1001, 'First booking', 12.50),
    );
    await CinemaDatabase.instance.insertBooking(
      buildBooking(1003, 'Third booking', 25.00),
    );
    await CinemaDatabase.instance.insertBooking(
      buildBooking(1002, 'Second booking', 12.50),
    );

    final List<Booking> bookings =
        await CinemaDatabase.instance.getAllBookings();

    expect(bookings.length, 3);
    expect(bookings[0].bookingNumber, 1003);
    expect(bookings[1].bookingNumber, 1002);
    expect(bookings[2].bookingNumber, 1001);
  });

  test('The database is initialised when no database is cached', () async {
    await CinemaDatabase.instance.close();

    final String folder = await getDatabasesPath();
    final String filePath = join(folder, 'cinema_data.db');

    await deleteDatabase(filePath);

    final Database database = await CinemaDatabase.instance.database;

    expect(database.isOpen, true);

    final List<Map<String, Object?>> bookings =
        await database.query('bookings');

    expect(bookings.length, 3);
  });
}
