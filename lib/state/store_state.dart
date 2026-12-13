import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

import '../core/strings.dart';
import '../data/models.dart';
import '../data/repositories.dart';

/// One small app-wide store: locale, cart badge, saved ids.
/// Everything else is read from the repositories by the screen that needs it.
class StoreState extends ChangeNotifier {
  final Database db;
  final CatalogRepository catalog;
  final CartRepository cart;
  final FavoritesRepository favorites;
  final OrderRepository orders;
  final AccountRepository account;

  bool isAr = true;
  int cartCount = 0;
  Set<String> favIds = <String>{};
  Address? defaultAddress;

  StoreState({
    required this.db,
    required this.catalog,
    required this.cart,
    required this.favorites,
    required this.orders,
    required this.account,
  });

  L10n get l10n => L10n(isAr);

  Future<void> load() async {
    final saved = await account.setting('locale');
    isAr = saved != 'en';
    await refresh();
  }

  Future<void> refresh() async {
    cartCount = await cart.count();
    favIds = await favorites.ids();
    defaultAddress = await account.defaultAddress();
    notifyListeners();
  }

  Future<void> refreshCart() async {
    cartCount = await cart.count();
    notifyListeners();
  }

  Future<void> setLocale(bool arabic) async {
    isAr = arabic;
    await account.setSetting('locale', arabic ? 'ar' : 'en');
    notifyListeners();
  }

  Future<bool> toggleFavorite(String productId) async {
    final nowFav = await favorites.toggle(productId);
    if (nowFav) {
      favIds.add(productId);
    } else {
      favIds.remove(productId);
    }
    notifyListeners();
    return nowFav;
  }

  bool isFavorite(String productId) => favIds.contains(productId);

  Future<void> addToCart({
    required String productId,
    required int qty,
    String size = '',
    String colorHex = '',
    String colorAr = '',
    String colorEn = '',
  }) async {
    await cart.add(
      productId: productId,
      qty: qty,
      size: size,
      colorHex: colorHex,
      colorAr: colorAr,
      colorEn: colorEn,
    );
    await refreshCart();
  }
}

class StoreScope extends InheritedNotifier<StoreState> {
  const StoreScope({super.key, required StoreState state, required super.child})
      : super(notifier: state);

  static StoreState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<StoreScope>();
    assert(scope != null, 'StoreScope is missing above this widget');
    return scope!.notifier!;
  }

  static StoreState read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<StoreScope>();
    assert(scope != null, 'StoreScope is missing above this widget');
    return scope!.notifier!;
  }
}
