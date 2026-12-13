import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

/// The web build runs the same SQL on SQLite compiled to WebAssembly, so the
/// browser preview behaves like the phone build (same schema, same queries).
DatabaseFactory get appDbFactory => databaseFactoryFfiWeb;
