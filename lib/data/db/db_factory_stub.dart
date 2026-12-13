import 'package:sqflite/sqflite.dart';

/// Native platforms (Android/iOS) use the default sqflite factory.
DatabaseFactory get appDbFactory => databaseFactory;
