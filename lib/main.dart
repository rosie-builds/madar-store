import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/colors.dart';
import 'data/db/app_database.dart';
import 'data/repositories.dart';
import 'state/store_state.dart';
import 'theme/app_theme.dart';
import 'ui/app_root.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BootApp());
}

/// Paints immediately, then opens the local database behind the splash so a
/// database problem can never leave the user staring at a blank screen.
class BootApp extends StatefulWidget {
  const BootApp({super.key});
  @override
  State<BootApp> createState() => _BootAppState();
}

class _BootAppState extends State<BootApp> {
  StoreState? _store;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _boot();
  }

  Future<void> _boot() async {
    final started = DateTime.now();
    try {
      final db = await AppDatabase.instance();
      final state = StoreState(
        db: db,
        catalog: CatalogRepository(db),
        cart: CartRepository(db),
        favorites: FavoritesRepository(db),
        orders: OrderRepository(db),
        account: AccountRepository(db),
      );
      await state.load();
      final elapsed = DateTime.now().difference(started);
      if (elapsed < const Duration(milliseconds: 1400)) {
        await Future.delayed(const Duration(milliseconds: 1400) - elapsed);
      }
      if (mounted) setState(() => _store = state);
    } catch (e, st) {
      debugPrint('MADAR boot failed: $e\n$st');
      if (mounted) setState(() => _error = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = _store;
    if (store == null) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(),
        builder: (context, child) =>
            Directionality(textDirection: TextDirection.rtl, child: child ?? const SizedBox()),
        home: _error == null
            ? const SplashScreen()
            : Scaffold(
                backgroundColor: AppColors.plum,
                body: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.storage_rounded, color: Colors.white, size: 42),
                        const SizedBox(height: 16),
                        const Text(
                          'تعذر فتح قاعدة البيانات المحلية',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: 'Almarai',
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.white),
                        ),
                        const SizedBox(height: 8),
                        Text('$_error',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontFamily: 'Almarai', fontSize: 11, color: Colors.white70)),
                      ],
                    ),
                  ),
                ),
              ),
      );
    }
    return StoreScope(
      state: store,
      child: AnimatedBuilder(
        animation: store,
        builder: (context, _) => MaterialApp(
          title: 'MADAR',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.build(),
          locale: Locale(store.isAr ? 'ar' : 'en'),
          supportedLocales: const [Locale('ar'), Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const RootShell(),
        ),
      ),
    );
  }
}
