import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'cart_screen.dart';
import 'widgets.dart';

class ProductScreen extends StatefulWidget {
  final String productId;
  const ProductScreen({super.key, required this.productId});
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  Product? _product;
  List<Variant> _sizes = [];
  List<Variant> _colors = [];
  List<Product> _related = [];
  Variant? _size;
  Variant? _color;
  int _qty = 1;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final state = StoreScope.read(context);
    final p = await state.catalog.product(widget.productId);
    final variants = await state.catalog.variants(widget.productId);
    final related = await state.catalog.related(widget.productId);
    if (!mounted) return;
    setState(() {
      _product = p;
      _sizes = variants.where((v) => v.kind == 'size').toList();
      _colors = variants.where((v) => v.kind == 'color').toList();
      _color = _colors.isNotEmpty ? _colors.first : null;
      _related = related;
      _loading = false;
    });
  }

  Future<void> _add({bool goToCart = false}) async {
    final state = StoreScope.read(context);
    final t = state.l10n;
    final p = _product!;
    if (_sizes.isNotEmpty && _size == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(t.t('selectSize'))));
      return;
    }
    await state.addToCart(
      productId: p.id,
      qty: _qty,
      size: _size?.valueEn ?? '',
      colorHex: _color?.hex ?? '',
      colorAr: _color?.valueAr ?? '',
      colorEn: _color?.valueEn ?? '',
    );
    if (!mounted) return;
    if (goToCart) {
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => const CartScreen(showBack: true)));
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(t.t('addedToCart')),
      action: SnackBarAction(
        label: t.t('cart'),
        textColor: AppColors.coral,
        onPressed: () => Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const CartScreen(showBack: true))),
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final ar = state.isAr;
    if (_loading || _product == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: AppColors.plum)));
    }
    final p = _product!;
    final fav = state.isFavorite(p.id);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  Stack(
                    children: [
                      AspectRatio(
                        aspectRatio: 1,
                        child: Image.asset(p.image, fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(color: AppColors.lilac)),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: _circleButton(Icons.arrow_back_rounded,
                            () => Navigator.of(context).pop()),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: _circleButton(
                          fav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          () => state.toggleFavorite(p.id),
                          color: fav ? AppColors.coral : AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.brand(ar).toUpperCase(),
                            style: const TextStyle(
                                fontFamily: 'Almarai',
                                fontSize: 10.5,
                                letterSpacing: 1,
                                color: AppColors.muted)),
                        const SizedBox(height: 6),
                        Text(p.name(ar), style: Theme.of(context).textTheme.headlineMedium),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            RatingStars(rating: p.rating, reviews: p.reviews),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: p.stock > 0
                                    ? AppColors.success.withValues(alpha: 0.12)
                                    : AppColors.danger.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                p.stock > 0 ? '${t.t('inStock')} · ${p.stock} ${t.t('left')}' : t.t('outOfStock'),
                                style: TextStyle(
                                  fontFamily: 'Almarai',
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: p.stock > 0 ? AppColors.success : AppColors.danger,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            PriceTag(price: p.price, oldPrice: p.oldPrice, size: 24),
                            const Spacer(),
                            if (p.discounted)
                              Text(
                                ar ? 'وفر ${formatNumber(p.saving)} ج.م' : 'Save EGP ${formatNumber(p.saving)}',
                                style: const TextStyle(
                                    fontFamily: 'Almarai',
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.coral),
                              ),
                          ],
                        ),
                        if (_sizes.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Text(t.t('size'),
                                  style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.muted)),
                              const SizedBox(width: 8),
                              if (_size != null)
                                Text(_size!.value(ar),
                                    style: const TextStyle(
                                        fontFamily: 'Almarai',
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.ink)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final v in _sizes)
                                GestureDetector(
                                  key: ValueKey('size-${v.valueEn}'),
                                  onTap: () => setState(() => _size = v),
                                  child: Container(
                                    width: 46,
                                    height: 42,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: _size?.id == v.id ? AppColors.plum : AppColors.surface,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                          color: _size?.id == v.id ? AppColors.plum : AppColors.line),
                                    ),
                                    child: Text(
                                      v.value(ar),
                                      style: TextStyle(
                                        fontFamily: 'Almarai',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: _size?.id == v.id ? Colors.white : AppColors.ink,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                        if (_colors.isNotEmpty) ...[
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Text(t.t('color'),
                                  style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.muted)),
                              const SizedBox(width: 8),
                              Text(_color?.value(ar) ?? '',
                                  style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.ink)),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              for (final v in _colors)
                                Padding(
                                  padding: const EdgeInsets.only(left: 10),
                                  child: GestureDetector(
                                    key: ValueKey('color-${v.valueEn}'),
                                    onTap: () => setState(() => _color = v),
                                    child: Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color: _colorFrom(v.hex),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: _color?.id == v.id ? AppColors.plum : AppColors.line,
                                          width: _color?.id == v.id ? 2.5 : 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 22),
                        Row(
                          children: [
                            Text(t.t('quantity'),
                                style: const TextStyle(
                                    fontFamily: 'Almarai',
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.muted)),
                            const SizedBox(width: 14),
                            QuantityStepper(qty: _qty, onChanged: (v) => setState(() => _qty = v), max: 10),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Container(height: 1, color: AppColors.line),
                        const SizedBox(height: 18),
                        Text(t.t('description'), style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 8),
                        Text(p.desc(ar),
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(color: AppColors.ink.withValues(alpha: 0.8))),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.line),
                          ),
                          child: Column(
                            children: [
                              _specRow(t.t('brand'), p.brand(ar)),
                              const SizedBox(height: 8),
                              _specRow(t.t('shipping'), t.t('estimate')),
                              const SizedBox(height: 8),
                              _specRow(t.t('payment'), t.t('cod')),
                            ],
                          ),
                        ),
                        if (_related.isNotEmpty) ...[
                          const SizedBox(height: 26),
                          Text(t.t('related'), style: Theme.of(context).textTheme.titleLarge),
                          const SizedBox(height: 12),
                          SizedBox(
                            height: 312,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: _related.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 12),
                              itemBuilder: (context, i) => SizedBox(
                                width: 152,
                                child: ProductCard(
                                  product: _related[i],
                                  onTap: () => Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                        builder: (_) => ProductScreen(productId: _related[i].id)),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.line)),
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: p.stock > 0 ? () => _add(goToCart: true) : null,
                        child: Text(t.t('cart')),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: FilledButton.icon(
                        key: const ValueKey('add-to-cart'),
                        onPressed: p.stock > 0 ? () => _add() : null,
                        icon: const Icon(Icons.shopping_bag_rounded, size: 18),
                        label: Text(t.t('addToCart')),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _specRow(String label, String value) => Row(
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Almarai', fontSize: 12, color: AppColors.muted)),
          const Spacer(),
          Flexible(
            child: Text(value,
                textAlign: TextAlign.end,
                style: const TextStyle(
                    fontFamily: 'Almarai',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink)),
          ),
        ],
      );

  Color _colorFrom(String hex) {
    if (hex.isEmpty) return AppColors.lilac;
    return Color(int.parse('FF${hex.replaceFirst('#', '')}', radix: 16));
  }

  Widget _circleButton(IconData icon, VoidCallback onTap, {Color color = AppColors.ink}) => Padding(
        padding: const EdgeInsets.all(6),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.94),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 19, color: color),
          ),
        ),
      );
}
