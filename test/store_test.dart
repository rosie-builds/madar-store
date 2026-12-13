import 'package:flutter_test/flutter_test.dart';
import 'package:madar/data/db/app_database.dart';
import 'package:madar/data/repositories.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();
  late CatalogRepository catalog;
  late CartRepository cart;
  late FavoritesRepository favorites;
  late OrderRepository orders;

  setUp(() async {
    await AppDatabase.reset();
    final db = await AppDatabase.instance(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
    catalog = CatalogRepository(db);
    cart = CartRepository(db);
    favorites = FavoritesRepository(db);
    orders = OrderRepository(db);
  });

  test('catalogue is seeded with Egyptian products and categories', () async {
    final cats = await catalog.categories();
    expect(cats.length, 6);
    expect(cats.first.count, greaterThan(0));
    final all = await catalog.products();
    expect(all.length, 27);
    expect(all.every((p) => p.price > 0), isTrue);
    final shoe = await catalog.product('p01');
    expect(shoe, isNotNull);
    expect(shoe!.nameAr, contains('سنيكرز'));
  });

  test('search matches Arabic and English text', () async {
    final ar = await catalog.products(query: 'سنيكرز');
    expect(ar.map((p) => p.id), contains('p01'));
    final en = await catalog.products(query: 'headphones');
    expect(en.map((p) => p.id), contains('p14'));
    final none = await catalog.products(query: 'zzzzzz');
    expect(none, isEmpty);
  });

  test('filters by price range, size and discount', () async {
    final cheap = await catalog.products(maxPrice: 500);
    expect(cheap.every((p) => p.price <= 500), isTrue);
    final size43 = await catalog.products(size: '43');
    expect(size43.map((p) => p.id), contains('p02'));
    final deals = await catalog.products(onlyDiscounted: true);
    expect(deals.every((p) => p.discounted), isTrue);
  });

  test('sorting by price ascends', () async {
    final items = await catalog.products(sort: 'priceAsc');
    for (var i = 1; i < items.length; i++) {
      expect(items[i].price >= items[i - 1].price, isTrue);
    }
  });

  test('cart merges the same variant and totals correctly', () async {
    await cart.add(productId: 'p09', qty: 1, size: 'M', colorHex: '#2B2A2E', colorAr: 'أسود', colorEn: 'Black');
    await cart.add(productId: 'p09', qty: 2, size: 'M', colorHex: '#2B2A2E', colorAr: 'أسود', colorEn: 'Black');
    var lines = await cart.lines();
    expect(lines.length, 1);
    expect(lines.first.qty, 3);
    expect(await cart.count(), 3);
    expect(await cart.subtotal(), 3 * 349);

    await cart.setQty(lines.first.id, 1);
    lines = await cart.lines();
    expect(lines.first.qty, 1);
    await cart.setQty(lines.first.id, 0);
    expect(await cart.lines(), isEmpty);
  });

  test('checkout creates an order, clears the cart and decrements stock', () async {
    final before = await catalog.product('p15');
    await cart.add(productId: 'p15', qty: 2, colorHex: '#F5F3EE', colorAr: 'أبيض', colorEn: 'White');
    final lines = await cart.lines();
    final order = await orders.place(
      lines: lines,
      name: 'محمد شعبان',
      phone: '+201000000000',
      governorate: 'الدقهلية',
      city: 'المنصورة',
      street: 'شارع الجيش',
      notes: '',
      payment: 'cod',
    );
    expect(order.code, startsWith('MDR-'));
    expect(order.total, 2 * 1890);
    expect(order.items.length, 1);
    expect(order.items.first.qty, 2);
    expect(order.status, 'placed');
    expect(await cart.lines(), isEmpty);
    final after = await catalog.product('p15');
    expect(after!.stock, before!.stock - 2);

    final list = await orders.list();
    expect(list.first.id, order.id);
    final loaded = await orders.byId(order.id);
    expect(loaded!.events.length, 1);
  });

  test('free shipping kicks in above 750 EGP', () async {
    expect(OrderRepository.shippingFor(749), 45);
    expect(OrderRepository.shippingFor(750), 0);
  });

  test('favourites toggle on and off', () async {
    expect(await favorites.ids(), isEmpty);
    final on = await favorites.toggle('p05');
    expect(on, isTrue);
    expect(await favorites.products(), hasLength(1));
    final off = await favorites.toggle('p05');
    expect(off, isFalse);
    expect(await favorites.products(), isEmpty);
  });
}
