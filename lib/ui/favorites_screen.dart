import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'product_screen.dart';
import 'widgets.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});
  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Product> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await StoreScope.read(context).favorites.products();
    if (!mounted) return;
    setState(() {
      _items = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    // Rebuild the list whenever the saved set changes.
    if (!_loading && _items.length != state.favIds.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _load());
    }
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
              child: Text(t.t('favorites'), style: Theme.of(context).textTheme.displaySmall),
            ),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator(color: AppColors.plum))
                  : _items.isEmpty
                      ? EmptyState(
                          icon: Icons.favorite_border_rounded,
                          title: t.t('emptyFavorites'),
                          hint: t.t('emptyFavoritesHint'),
                        )
                      : GridView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.56,
                          ),
                          itemCount: _items.length,
                          itemBuilder: (context, i) => ProductCard(
                            product: _items[i],
                            onTap: () async {
                              await Navigator.of(context).push(MaterialPageRoute(
                                  builder: (_) => ProductScreen(productId: _items[i].id)));
                              _load();
                            },
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
