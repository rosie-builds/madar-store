import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'cart_screen.dart';
import 'category_screen.dart';
import 'product_screen.dart';
import 'search_screen.dart';
import 'widgets.dart';

class HomeScreen extends StatefulWidget {
  final void Function(int tab)? onOpenTab;
  const HomeScreen({super.key, this.onOpenTab});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Category> _categories = [];
  List<Product> _best = [];
  List<Product> _fresh = [];
  List<Product> _deals = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final state = StoreScope.read(context);
    final results = await Future.wait([
      state.catalog.categories(),
      state.catalog.bestSellers(limit: 8),
      state.catalog.newArrivals(limit: 6),
      state.catalog.deals(limit: 6),
    ]);
    if (!mounted) return;
    setState(() {
      _categories = results[0] as List<Category>;
      _best = results[1] as List<Product>;
      _fresh = results[2] as List<Product>;
      _deals = results[3] as List<Product>;
      _loading = false;
    });
  }

  void _openProduct(Product p) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProductScreen(productId: p.id)));
  }

  void _openCategory(Category c) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => CategoryScreen(category: c)));
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final ar = state.isAr;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.plum,
          onRefresh: _load,
          child: ListView(
            padding: const EdgeInsets.only(bottom: 28),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Row(
                  children: [
                    const BrandMark(size: 32),
                    const Spacer(),
                    CartIconButton(
                      onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const CartScreen())),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: Text(
                  ar ? 'صباح الخير 👋' : 'Good morning 👋',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 2, 20, 16),
                child: Text(
                  ar ? 'إيه اللي ناقصك النهاردة؟' : 'What are you after today?',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GestureDetector(
                  onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SearchScreen())),
                  child: Container(
                    height: 52,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.line),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search_rounded, size: 20, color: AppColors.muted),
                        const SizedBox(width: 10),
                        Text(t.t('search'),
                            style: const TextStyle(
                                fontFamily: 'Almarai', fontSize: 13.5, color: AppColors.muted)),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.lilac,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: const Icon(Icons.tune_rounded, size: 15, color: AppColors.plum),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 168,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [AppColors.plum, AppColors.plumDark],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: -30,
                        bottom: -40,
                        child: Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.coral.withValues(alpha: 0.85),
                          ),
                        ),
                      ),
                      Positioned(
                        right: -20,
                        top: -30,
                        child: Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.07),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t.t('bannerTitle'),
                              style: const TextStyle(
                                fontFamily: 'ElMessiri',
                                fontSize: 27,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 6),
                            SizedBox(
                              width: 200,
                              child: Text(
                                t.t('bannerSub'),
                                style: TextStyle(
                                  fontFamily: 'Almarai',
                                  fontSize: 12.5,
                                  height: 1.4,
                                  color: Colors.white.withValues(alpha: 0.82),
                                ),
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () => widget.onOpenTab?.call(1),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  t.t('shopNow'),
                                  style: const TextStyle(
                                    fontFamily: 'Almarai',
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.plum,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 26),
              SectionHeader(
                title: t.t('shopByCategory'),
                actionLabel: t.t('seeAll'),
                onAction: () => widget.onOpenTab?.call(1),
              ),
              SizedBox(
                height: 104,
                child: _loading
                    ? const SizedBox.shrink()
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _categories.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, i) {
                          final c = _categories[i];
                          return GestureDetector(
                            key: ValueKey('home-category-${c.id}'),
                            onTap: () => _openCategory(c),
                            child: SizedBox(
                              width: 78,
                              child: Column(
                                children: [
                                  Container(
                                    width: 64,
                                    height: 64,
                                    decoration: BoxDecoration(
                                      color: AppColors.surface,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: AppColors.line),
                                    ),
                                    child: Icon(categoryIcon(c.icon), size: 25, color: AppColors.plum),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    c.name(ar),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.ink,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
              const SizedBox(height: 22),
              SectionHeader(title: t.t('bestSellers')),
              SizedBox(
                height: 336,
                child: _loading
                    ? const SizedBox.shrink()
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _best.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, i) => SizedBox(
                          width: 168,
                          child: ProductCard(
                            product: _best[i],
                            onTap: () => _openProduct(_best[i]),
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 26),
              SectionHeader(
                title: t.t('todayDeals'),
                actionLabel: t.t('seeAll'),
                onAction: () => widget.onOpenTab?.call(1),
              ),
              if (!_loading)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      for (final p in _deals.take(2))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _DealRow(product: p, onTap: () => _openProduct(p)),
                        ),
                    ],
                  ),
                ),
              const SizedBox(height: 18),
              SectionHeader(title: t.t('newArrivals')),
              if (!_loading)
                GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.56,
                  ),
                  itemCount: _fresh.length,
                  itemBuilder: (context, i) => ProductCard(
                    product: _fresh[i],
                    onTap: () => _openProduct(_fresh[i]),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DealRow extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  const _DealRow({required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final ar = state.isAr;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(product.image,
                  width: 76, height: 84, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(width: 76, height: 84, color: AppColors.lilac)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.brand(ar).toUpperCase(),
                      style: const TextStyle(
                          fontFamily: 'Almarai',
                          fontSize: 10,
                          letterSpacing: 0.5,
                          color: AppColors.muted)),
                  const SizedBox(height: 3),
                  Text(product.name(ar),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontFamily: 'Almarai',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      PriceTag(price: product.price, oldPrice: product.oldPrice, size: 14),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.coral.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          ar ? 'وفر ${formatNumber(product.saving)}' : 'Save ${formatNumber(product.saving)}',
                          style: const TextStyle(
                              fontFamily: 'Almarai',
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: AppColors.coral),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
