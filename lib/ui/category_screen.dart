import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'product_screen.dart';
import 'widgets.dart';

class CategoryScreen extends StatefulWidget {
  final Category category;
  const CategoryScreen({super.key, required this.category});
  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  List<Product> _items = [];
  bool _loading = true;
  String _sort = 'newest';
  int? _minPrice;
  int? _maxPrice;
  String? _size;
  String? _colorHex;
  bool _onlyDeals = false;
  List<Variant> _sizeOptions = [];
  List<Variant> _colorOptions = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final state = StoreScope.read(context);
    final items = await state.catalog.products(
      categoryId: widget.category.id,
      sort: _sort,
      minPrice: _minPrice,
      maxPrice: _maxPrice,
      size: _size,
      colorHex: _colorHex,
      onlyDiscounted: _onlyDeals,
    );
    final all = await state.catalog.products(categoryId: widget.category.id);
    final sizes = <String, Variant>{};
    final colors = <String, Variant>{};
    for (final p in all) {
      for (final v in await state.catalog.variants(p.id)) {
        if (v.kind == 'size') sizes.putIfAbsent(v.valueEn, () => v);
        if (v.kind == 'color') colors.putIfAbsent(v.hex, () => v);
      }
    }
    if (!mounted) return;
    setState(() {
      _items = items;
      _sizeOptions = sizes.values.toList();
      _colorOptions = colors.values.toList();
      _loading = false;
    });
  }

  void _openFilters() {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final ar = state.isAr;
    final min = TextEditingController(text: _minPrice?.toString() ?? '');
    final max = TextEditingController(text: _maxPrice?.toString() ?? '');
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.sand,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 26),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t.t('filters'), style: Theme.of(ctx).textTheme.headlineSmall),
              const SizedBox(height: 16),
              Text(t.t('priceRange'),
                  style: const TextStyle(
                      fontFamily: 'Almarai',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.muted)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                      child: TextField(
                          controller: min,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(hintText: t.t('from')))),
                  const SizedBox(width: 10),
                  Expanded(
                      child: TextField(
                          controller: max,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(hintText: t.t('to')))),
                ],
              ),
              if (_sizeOptions.isNotEmpty) ...[
                const SizedBox(height: 18),
                Text(t.t('size'),
                    style: const TextStyle(
                        fontFamily: 'Almarai',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.muted)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final v in _sizeOptions)
                      Pill(
                        label: v.value(ar),
                        active: _size == v.valueEn,
                        onTap: () {
                          setSheet(() {});
                          setState(() => _size = _size == v.valueEn ? null : v.valueEn);
                        },
                      ),
                  ],
                ),
              ],
              if (_colorOptions.isNotEmpty) ...[
                const SizedBox(height: 18),
                Text(t.t('color'),
                    style: const TextStyle(
                        fontFamily: 'Almarai',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.muted)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final v in _colorOptions)
                      GestureDetector(
                        onTap: () {
                          setState(() => _colorHex = _colorHex == v.hex ? null : v.hex);
                          setSheet(() {});
                        },
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: _hex(v.hex),
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: _colorHex == v.hex ? AppColors.plum : AppColors.line,
                                width: _colorHex == v.hex ? 2.4 : 1),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _minPrice = null;
                          _maxPrice = null;
                          _size = null;
                          _colorHex = null;
                          _onlyDeals = false;
                        });
                        Navigator.of(ctx).pop();
                        _load();
                      },
                      child: Text(t.t('reset')),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        setState(() {
                          _minPrice = int.tryParse(min.text.trim());
                          _maxPrice = int.tryParse(max.text.trim());
                        });
                        Navigator.of(ctx).pop();
                        _load();
                      },
                      child: Text(t.t('apply')),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _hex(String h) {
    if (h.isEmpty) return AppColors.lilac;
    final v = h.replaceFirst('#', '');
    return Color(int.parse('FF$v', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final ar = state.isAr;
    final activeFilters = (_minPrice != null || _maxPrice != null || _size != null || _colorHex != null || _onlyDeals);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name(ar)),
        actions: [
          IconButton(
            onPressed: _openFilters,
            icon: Badge(
              isLabelVisible: activeFilters,
              backgroundColor: AppColors.coral,
              child: const Icon(Icons.tune_rounded),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                Pill(label: t.t('sortNewest'), active: _sort == 'newest', onTap: () { setState(() => _sort = 'newest'); _load(); }),
                const SizedBox(width: 8),
                Pill(label: t.t('sortPriceLow'), active: _sort == 'priceAsc', onTap: () { setState(() => _sort = 'priceAsc'); _load(); }),
                const SizedBox(width: 8),
                Pill(label: t.t('sortPriceHigh'), active: _sort == 'priceDesc', onTap: () { setState(() => _sort = 'priceDesc'); _load(); }),
                const SizedBox(width: 8),
                Pill(label: t.t('sortRating'), active: _sort == 'rating', onTap: () { setState(() => _sort = 'rating'); _load(); }),
                const SizedBox(width: 8),
                Pill(label: ar ? 'عليها خصم' : 'On sale', active: _onlyDeals, onTap: () { setState(() => _onlyDeals = !_onlyDeals); _load(); }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            child: Row(
              children: [
                Text('${_items.length} ${t.t('results')}',
                    style: Theme.of(context).textTheme.bodySmall),
                const Spacer(),
                if (activeFilters)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _minPrice = null;
                        _maxPrice = null;
                        _size = null;
                        _colorHex = null;
                        _onlyDeals = false;
                      });
                      _load();
                    },
                    child: Text(t.t('reset')),
                  ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator(color: AppColors.plum))
                : _items.isEmpty
                    ? EmptyState(
                        icon: Icons.search_off_rounded,
                        title: t.t('noResults'),
                        hint: t.t('tryOther'),
                        actionLabel: t.t('reset'),
                        onAction: () {
                          setState(() {
                            _minPrice = null;
                            _maxPrice = null;
                            _size = null;
                            _colorHex = null;
                            _onlyDeals = false;
                          });
                          _load();
                        },
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 10, 20, 26),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.56,
                        ),
                        itemCount: _items.length,
                        itemBuilder: (context, i) => ProductCard(
                          product: _items[i],
                          onTap: () => Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => ProductScreen(productId: _items[i].id))),
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
