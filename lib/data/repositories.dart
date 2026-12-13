import 'package:sqflite/sqflite.dart';

import 'models.dart';

class CatalogRepository {
  final Database db;
  CatalogRepository(this.db);

  Future<List<Category>> categories() async {
    final rows = await db.rawQuery('''
      SELECT c.*, (SELECT COUNT(*) FROM products p WHERE p.category_id = c.id) AS item_count
      FROM categories c ORDER BY c.sort''');
    return rows.map(Category.fromMap).toList();
  }

  Future<Category?> category(String id) async {
    final rows = await db.rawQuery('''
      SELECT c.*, (SELECT COUNT(*) FROM products p WHERE p.category_id = c.id) AS item_count
      FROM categories c WHERE c.id = ? LIMIT 1''', [id]);
    return rows.isEmpty ? null : Category.fromMap(rows.first);
  }

  Future<List<Product>> products({
    String? categoryId,
    String? query,
    int? minPrice,
    int? maxPrice,
    String? size,
    String? colorHex,
    bool onlyDiscounted = false,
    String sort = 'newest',
    int? limit,
  }) async {
    final where = <String>[];
    final args = <Object?>[];
    if (categoryId != null && categoryId.isNotEmpty) {
      where.add('p.category_id = ?');
      args.add(categoryId);
    }
    final q = (query ?? '').trim();
    if (q.isNotEmpty) {
      final like = '%$q%';
      where.add('(p.name_ar LIKE ? OR p.name_en LIKE ? OR p.brand_ar LIKE ? OR p.brand_en LIKE ? '
          'OR p.desc_ar LIKE ? OR p.desc_en LIKE ?)');
      args.addAll([like, like, like, like, like, like]);
    }
    if (minPrice != null) {
      where.add('p.price >= ?');
      args.add(minPrice);
    }
    if (maxPrice != null) {
      where.add('p.price <= ?');
      args.add(maxPrice);
    }
    if (onlyDiscounted) {
      where.add('p.old_price IS NOT NULL AND p.old_price > p.price');
    }
    if (size != null && size.isNotEmpty) {
      where.add("EXISTS (SELECT 1 FROM variants v WHERE v.product_id = p.id AND v.kind = 'size' AND v.value_en = ?)");
      args.add(size);
    }
    if (colorHex != null && colorHex.isNotEmpty) {
      where.add("EXISTS (SELECT 1 FROM variants v WHERE v.product_id = p.id AND v.kind = 'color' AND v.hex = ?)");
      args.add(colorHex);
    }
    final order = switch (sort) {
      'priceAsc' => 'p.price ASC',
      'priceDesc' => 'p.price DESC',
      'rating' => 'p.rating DESC, p.reviews DESC',
      _ => 'p.created_at DESC',
    };
    final sql = StringBuffer('SELECT p.* FROM products p');
    if (where.isNotEmpty) sql.write(' WHERE ${where.join(' AND ')}');
    sql.write(' ORDER BY $order');
    if (limit != null) sql.write(' LIMIT $limit');
    final rows = await db.rawQuery(sql.toString(), args);
    return rows.map(Product.fromMap).toList();
  }

  Future<Product?> product(String id) async {
    final rows = await db.query('products', where: 'id = ?', whereArgs: [id], limit: 1);
    return rows.isEmpty ? null : Product.fromMap(rows.first);
  }

  Future<List<Product>> byIds(List<String> ids) async {
    if (ids.isEmpty) return [];
    final marks = List.filled(ids.length, '?').join(',');
    final rows = await db.rawQuery('SELECT * FROM products WHERE id IN ($marks)', ids);
    final byId = {for (final r in rows) r['id'] as String: Product.fromMap(r)};
    return ids.where(byId.containsKey).map((id) => byId[id]!).toList();
  }

  Future<List<Variant>> variants(String productId) async {
    final rows = await db.query('variants',
        where: 'product_id = ?', whereArgs: [productId], orderBy: 'id ASC');
    return rows.map(Variant.fromMap).toList();
  }

  Future<List<Product>> related(String productId, {int limit = 6}) async {
    final p = await product(productId);
    if (p == null) return [];
    final rows = await db.query('products',
        where: 'category_id = ? AND id != ?',
        whereArgs: [p.categoryId, productId],
        orderBy: 'rating DESC',
        limit: limit);
    return rows.map(Product.fromMap).toList();
  }

  Future<List<Product>> bestSellers({int limit = 8}) async {
    final rows = await db.query('products', orderBy: 'reviews DESC, rating DESC', limit: limit);
    return rows.map(Product.fromMap).toList();
  }

  Future<List<Product>> newArrivals({int limit = 8}) async {
    final rows = await db.query('products', orderBy: 'created_at DESC', limit: limit);
    return rows.map(Product.fromMap).toList();
  }

  Future<List<Product>> deals({int limit = 6}) async {
    final rows = await db.rawQuery(
        'SELECT * FROM products WHERE old_price IS NOT NULL AND old_price > price '
        'ORDER BY (old_price - price) DESC LIMIT $limit');
    return rows.map(Product.fromMap).toList();
  }

  Future<List<String>> brands() async {
    final rows = await db.rawQuery('SELECT DISTINCT brand_ar FROM products ORDER BY brand_ar');
    return rows.map((r) => r['brand_ar'] as String).toList();
  }
}

class CartRepository {
  final Database db;
  CartRepository(this.db);

  static const _select = '''
    SELECT c.id AS cart_id, c.size, c.color_hex, c.color_ar, c.color_en, c.qty,
           p.id, p.category_id, p.name_ar, p.name_en, p.brand_ar, p.brand_en, p.desc_ar, p.desc_en,
           p.price, p.old_price, p.image, p.rating, p.reviews, p.stock, p.badge_ar, p.badge_en, p.created_at
    FROM cart_items c JOIN products p ON p.id = c.product_id''';

  Future<List<CartLine>> lines() async {
    final rows = await db.rawQuery('$_select ORDER BY c.id DESC');
    return rows.map(CartLine.fromMap).toList();
  }

  Future<int> count() async {
    final rows = await db.rawQuery('SELECT COALESCE(SUM(qty), 0) AS n FROM cart_items');
    return (rows.first['n'] as int?) ?? 0;
  }

  /// Adding the same product + size + colour bumps the existing row instead of
  /// creating a duplicate line.
  Future<void> add({
    required String productId,
    required int qty,
    String size = '',
    String colorHex = '',
    String colorAr = '',
    String colorEn = '',
  }) async {
    final existing = await db.query('cart_items',
        where: 'product_id = ? AND size = ? AND color_hex = ?',
        whereArgs: [productId, size, colorHex],
        limit: 1);
    if (existing.isEmpty) {
      await db.insert('cart_items', {
        'product_id': productId,
        'size': size,
        'color_hex': colorHex,
        'color_ar': colorAr,
        'color_en': colorEn,
        'qty': qty,
        'added_at': DateTime.now().millisecondsSinceEpoch,
      });
    } else {
      final row = existing.first;
      await db.update('cart_items', {'qty': (row['qty'] as int) + qty},
          where: 'id = ?', whereArgs: [row['id']]);
    }
  }

  Future<void> setQty(int cartId, int qty) async {
    if (qty <= 0) {
      await remove(cartId);
    } else {
      await db.update('cart_items', {'qty': qty}, where: 'id = ?', whereArgs: [cartId]);
    }
  }

  Future<void> remove(int cartId) async =>
      db.delete('cart_items', where: 'id = ?', whereArgs: [cartId]);

  Future<void> clear() async => db.delete('cart_items');

  Future<int> subtotal() async {
    final rows = await db.rawQuery(
        'SELECT COALESCE(SUM(p.price * c.qty), 0) AS s FROM cart_items c JOIN products p ON p.id = c.product_id');
    return (rows.first['s'] as int?) ?? 0;
  }
}

class FavoritesRepository {
  final Database db;
  FavoritesRepository(this.db);

  Future<Set<String>> ids() async {
    final rows = await db.query('favorites', columns: ['product_id']);
    return rows.map((r) => r['product_id'] as String).toSet();
  }

  Future<List<Product>> products() async {
    final rows = await db.rawQuery('''
      SELECT p.* FROM favorites f JOIN products p ON p.id = f.product_id
      ORDER BY f.added_at DESC''');
    return rows.map(Product.fromMap).toList();
  }

  Future<bool> toggle(String productId) async {
    final existing =
        await db.query('favorites', where: 'product_id = ?', whereArgs: [productId], limit: 1);
    if (existing.isEmpty) {
      await db.insert('favorites',
          {'product_id': productId, 'added_at': DateTime.now().millisecondsSinceEpoch});
      return true;
    }
    await db.delete('favorites', where: 'product_id = ?', whereArgs: [productId]);
    return false;
  }
}

class OrderRepository {
  final Database db;
  OrderRepository(this.db);

  static const shippingFee = 45;
  static const freeShippingOver = 750;

  static int shippingFor(int subtotal) => subtotal >= freeShippingOver ? 0 : shippingFee;

  Future<Order> place({
    required List<CartLine> lines,
    required String name,
    required String phone,
    required String governorate,
    required String city,
    required String street,
    required String notes,
    required String payment,
    int discount = 0,
  }) async {
    final subtotal = lines.fold<int>(0, (s, l) => s + l.lineTotal);
    final shipping = shippingFor(subtotal);
    final total = subtotal + shipping - discount;
    final now = DateTime.now();
    final code = 'MDR-${2600 + now.millisecondsSinceEpoch % 700}';
    final id = 'ord-${now.millisecondsSinceEpoch}';
    await db.transaction((txn) async {
      await txn.insert('orders', {
        'id': id,
        'code': code,
        'created_at': now.millisecondsSinceEpoch,
        'status': 'placed',
        'subtotal': subtotal,
        'shipping': shipping,
        'discount': discount,
        'total': total,
        'name': name,
        'phone': phone,
        'governorate': governorate,
        'city': city,
        'street': street,
        'notes': notes,
        'payment': payment,
      });
      for (final l in lines) {
        await txn.insert('order_items', {
          'order_id': id,
          'product_id': l.product.id,
          'name_ar': l.product.nameAr,
          'name_en': l.product.nameEn,
          'image': l.product.image,
          'size': l.size,
          'color_ar': l.colorAr,
          'color_en': l.colorEn,
          'qty': l.qty,
          'unit_price': l.product.price,
        });
        await txn.rawUpdate(
            'UPDATE products SET stock = MAX(0, stock - ?) WHERE id = ?', [l.qty, l.product.id]);
      }
      await txn.insert('order_events',
          {'order_id': id, 'status': 'placed', 'at': now.millisecondsSinceEpoch});
      await txn.delete('cart_items');
    });
    return (await byId(id))!;
  }

  Future<List<Order>> list() async {
    final rows = await db.rawQuery('''
      SELECT o.*, (SELECT COALESCE(SUM(qty),0) FROM order_items i WHERE i.order_id = o.id) AS item_count
      FROM orders o ORDER BY o.created_at DESC''');
    return rows.map(Order.fromMap).toList();
  }

  Future<Order?> byId(String id) async {
    final rows = await db.rawQuery('''
      SELECT o.*, (SELECT COALESCE(SUM(qty),0) FROM order_items i WHERE i.order_id = o.id) AS item_count
      FROM orders o WHERE o.id = ? LIMIT 1''', [id]);
    if (rows.isEmpty) return null;
    final order = Order.fromMap(rows.first);
    final items = await db.query('order_items', where: 'order_id = ?', whereArgs: [id], orderBy: 'id');
    final events = await db.query('order_events', where: 'order_id = ?', whereArgs: [id], orderBy: 'at');
    return order.copyWith(
      items: items.map(OrderItem.fromMap).toList(),
      events: events.map(OrderEvent.fromMap).toList(),
    );
  }

  Future<int> openCount() async {
    final rows = await db.rawQuery(
        "SELECT COUNT(*) AS n FROM orders WHERE status != 'delivered' AND status != 'canceled'");
    return (rows.first['n'] as int?) ?? 0;
  }
}

class AccountRepository {
  final Database db;
  AccountRepository(this.db);

  Future<String?> setting(String key) async {
    final rows = await db.query('settings', where: 'key = ?', whereArgs: [key], limit: 1);
    return rows.isEmpty ? null : rows.first['value'] as String;
  }

  Future<void> setSetting(String key, String value) async {
    await db.insert('settings', {'key': key, 'value': value},
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Address>> addresses() async {
    final rows = await db.query('addresses', orderBy: 'is_default DESC, id DESC');
    return rows.map(Address.fromMap).toList();
  }

  Future<Address?> defaultAddress() async {
    final rows = await db.query('addresses', orderBy: 'is_default DESC, id DESC', limit: 1);
    return rows.isEmpty ? null : Address.fromMap(rows.first);
  }

  Future<Address> saveAddress(Address a) async {
    if (a.isDefault) {
      await db.update('addresses', {'is_default': 0});
    }
    if (a.id == null) {
      final id = await db.insert('addresses', a.toMap());
      return Address(
        id: id,
        label: a.label,
        name: a.name,
        phone: a.phone,
        governorate: a.governorate,
        city: a.city,
        street: a.street,
        isDefault: a.isDefault,
      );
    }
    await db.update('addresses', a.toMap(), where: 'id = ?', whereArgs: [a.id]);
    return a;
  }

  Future<void> deleteAddress(int id) async =>
      db.delete('addresses', where: 'id = ?', whereArgs: [id]);
}
