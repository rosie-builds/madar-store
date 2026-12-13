import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../seed_catalogue.dart';
import 'db_factory.dart';

/// Opens (and on first run seeds) the local SQLite database.
class AppDatabase {
  static Database? _db;

  static Future<Database> instance({DatabaseFactory? factory, String? path}) async {
    if (_db != null) return _db!;
    final f = factory ?? appDbFactory;
    final dbPath = path ?? (kIsWeb ? 'madar.db' : p.join(await f.getDatabasesPath(), 'madar.db'));
    _db = await f.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
        version: 1,
        onConfigure: (db) async {
          await db.execute('PRAGMA foreign_keys = ON');
        },
        onCreate: (db, version) async {
          await _createSchema(db);
          await _seed(db);
        },
      ),
    );
    return _db!;
  }

  static Future<void> reset() async {
    final db = _db;
    _db = null;
    await db?.close();
  }

  static Future<void> _createSchema(Database db) async {
    await db.execute('''
      CREATE TABLE categories(
        id TEXT PRIMARY KEY, name_ar TEXT NOT NULL, name_en TEXT NOT NULL,
        icon TEXT NOT NULL, sort INTEGER NOT NULL DEFAULT 0)''');
    await db.execute('''
      CREATE TABLE products(
        id TEXT PRIMARY KEY, category_id TEXT NOT NULL, name_ar TEXT NOT NULL, name_en TEXT NOT NULL,
        brand_ar TEXT NOT NULL, brand_en TEXT NOT NULL, desc_ar TEXT NOT NULL, desc_en TEXT NOT NULL,
        price INTEGER NOT NULL, old_price INTEGER, image TEXT NOT NULL, rating REAL NOT NULL,
        reviews INTEGER NOT NULL, stock INTEGER NOT NULL, badge_ar TEXT, badge_en TEXT,
        created_at INTEGER NOT NULL)''');
    await db.execute('''
      CREATE TABLE variants(
        id INTEGER PRIMARY KEY AUTOINCREMENT, product_id TEXT NOT NULL, kind TEXT NOT NULL,
        value_ar TEXT NOT NULL, value_en TEXT NOT NULL, hex TEXT, stock INTEGER NOT NULL DEFAULT 0)''');
    await db.execute('''
      CREATE TABLE cart_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT, product_id TEXT NOT NULL, size TEXT NOT NULL DEFAULT '',
        color_hex TEXT NOT NULL DEFAULT '', color_ar TEXT NOT NULL DEFAULT '', color_en TEXT NOT NULL DEFAULT '',
        qty INTEGER NOT NULL, added_at INTEGER NOT NULL, UNIQUE(product_id, size, color_hex))''');
    await db.execute('''
      CREATE TABLE favorites(product_id TEXT PRIMARY KEY, added_at INTEGER NOT NULL)''');
    await db.execute('''
      CREATE TABLE orders(
        id TEXT PRIMARY KEY, code TEXT NOT NULL, created_at INTEGER NOT NULL, status TEXT NOT NULL,
        subtotal INTEGER NOT NULL, shipping INTEGER NOT NULL, discount INTEGER NOT NULL DEFAULT 0,
        total INTEGER NOT NULL, name TEXT NOT NULL, phone TEXT NOT NULL, governorate TEXT NOT NULL,
        city TEXT NOT NULL, street TEXT NOT NULL, notes TEXT NOT NULL DEFAULT '', payment TEXT NOT NULL)''');
    await db.execute('''
      CREATE TABLE order_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT, order_id TEXT NOT NULL, product_id TEXT NOT NULL,
        name_ar TEXT NOT NULL, name_en TEXT NOT NULL, image TEXT NOT NULL, size TEXT NOT NULL DEFAULT '',
        color_ar TEXT NOT NULL DEFAULT '', color_en TEXT NOT NULL DEFAULT '',
        qty INTEGER NOT NULL, unit_price INTEGER NOT NULL)''');
    await db.execute('''
      CREATE TABLE order_events(
        id INTEGER PRIMARY KEY AUTOINCREMENT, order_id TEXT NOT NULL, status TEXT NOT NULL, at INTEGER NOT NULL)''');
    await db.execute('''
      CREATE TABLE addresses(
        id INTEGER PRIMARY KEY AUTOINCREMENT, label TEXT NOT NULL, name TEXT NOT NULL, phone TEXT NOT NULL,
        governorate TEXT NOT NULL, city TEXT NOT NULL, street TEXT NOT NULL, is_default INTEGER NOT NULL DEFAULT 0)''');
    await db.execute('CREATE TABLE settings(key TEXT PRIMARY KEY, value TEXT NOT NULL)');
    await db.execute('CREATE INDEX idx_products_cat ON products(category_id)');
    await db.execute('CREATE INDEX idx_variants_product ON variants(product_id)');
    await db.execute('CREATE INDEX idx_order_items_order ON order_items(order_id)');
    await db.execute('CREATE INDEX idx_order_events_order ON order_events(order_id)');
    await db.execute('CREATE INDEX idx_orders_created ON orders(created_at DESC)');
  }

  static Future<void> _seed(Database db) async {
    final now = DateTime.now();
    var sort = 0;
    for (final c in seedCategories) {
      await db.insert('categories', {
        'id': c.id, 'name_ar': c.nameAr, 'name_en': c.nameEn, 'icon': c.icon, 'sort': sort++,
      });
    }
    for (final s in seedProducts) {
      final createdAt = now.subtract(Duration(days: s.daysAgo)).millisecondsSinceEpoch;
      await db.insert('products', {
        'id': s.id,
        'category_id': s.cat,
        'name_ar': s.nameAr,
        'name_en': s.nameEn,
        'brand_ar': s.brand,
        'brand_en': s.brand,
        'desc_ar': s.descAr,
        'desc_en': s.descEn,
        'price': s.price,
        'old_price': s.oldPrice,
        'image': 'assets/products/${s.slug}.jpg',
        'rating': s.rating,
        'reviews': s.reviews,
        'stock': s.stock,
        'badge_ar': s.badgeAr,
        'badge_en': s.badgeEn,
        'created_at': createdAt,
      });
      var i = 0;
      for (final size in s.sizes) {
        await db.insert('variants', {
          'product_id': s.id, 'kind': 'size', 'value_ar': size, 'value_en': size,
          'hex': '', 'stock': 4 + (i * 3) % 9,
        });
        i++;
      }
      for (final color in s.colors) {
        await db.insert('variants', {
          'product_id': s.id, 'kind': 'color', 'value_ar': color[1], 'value_en': color[2],
          'hex': color[0], 'stock': s.stock,
        });
      }
    }

    // A default delivery address and two past orders so the account and
    // orders screens have real history on a fresh install.
    await db.insert('addresses', {
      'label': 'البيت', 'name': 'محمد شعبان', 'phone': '+201000000000',
      'governorate': 'الدقهلية', 'city': 'المنصورة',
      'street': 'شارع الجيش — عمارة ١٢، الدور الثالث', 'is_default': 1,
    });
    await db.insert('settings', {'key': 'locale', 'value': 'ar'});
    await db.insert('settings', {'key': 'coupon', 'value': ''});

    Future<void> pastOrder({
      required String code,
      required int daysAgo,
      required String status,
      required List<List<String>> items, // [productId, qty]
      required List<String> timeline,
    }) async {
      final placed = now.subtract(Duration(days: daysAgo));
      var subtotal = 0;
      final rows = <Map<String, Object?>>[];
      for (final it in items) {
        final prod = await db.query('products', where: 'id = ?', whereArgs: [it[0]], limit: 1);
        if (prod.isEmpty) continue;
        final row = prod.first;
        final qty = int.parse(it[1]);
        subtotal += (row['price'] as int) * qty;
        rows.add({
          'product_id': row['id'],
          'name_ar': row['name_ar'],
          'name_en': row['name_en'],
          'image': row['image'],
          'size': (row['category_id'] == 'shoes' || row['category_id'] == 'clothing') ? 'M' : '',
          'color_ar': 'أسود',
          'color_en': 'Black',
          'qty': qty,
          'unit_price': row['price'],
        });
      }
      final shipping = subtotal >= 750 ? 0 : 45;
      final id = 'ord-${placed.millisecondsSinceEpoch}';
      await db.insert('orders', {
        'id': id,
        'code': code,
        'created_at': placed.millisecondsSinceEpoch,
        'status': status,
        'subtotal': subtotal,
        'shipping': shipping,
        'discount': 0,
        'total': subtotal + shipping,
        'name': 'محمد شعبان',
        'phone': '+201000000000',
        'governorate': 'الدقهلية',
        'city': 'المنصورة',
        'street': 'شارع الجيش — عمارة ١٢، الدور الثالث',
        'notes': '',
        'payment': 'cod',
      });
      for (final r in rows) {
        await db.insert('order_items', {...r, 'order_id': id});
      }
      for (var i = 0; i < timeline.length; i++) {
        await db.insert('order_events', {
          'order_id': id,
          'status': timeline[i],
          'at': placed.add(Duration(hours: i * 9)).millisecondsSinceEpoch,
        });
      }
    }

    await pastOrder(
      code: 'MDR-2481',
      daysAgo: 12,
      status: 'delivered',
      items: [
        ['p09', '2'],
        ['p23', '1'],
      ],
      timeline: ['placed', 'confirmed', 'preparing', 'shipped', 'delivered'],
    );
    await pastOrder(
      code: 'MDR-2503',
      daysAgo: 2,
      status: 'shipped',
      items: [
        ['p14', '1'],
      ],
      timeline: ['placed', 'confirmed', 'preparing', 'shipped'],
    );
  }
}
