import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'product_screen.dart';
import 'widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  List<Product> _results = [];
  List<String> _suggested = [];
  bool _loading = false;
  bool _searched = false;
  String _sort = 'newest';

  @override
  void initState() {
    super.initState();
    _loadSuggestions();
  }

  Future<void> _loadSuggestions() async {
    final list = await StoreScope.read(context).catalog.bestSellers(limit: 6);
    if (!mounted) return;
    setState(() => _suggested = list.map((p) => p.nameAr).toList());
  }

  Future<void> _run(String q) async {
    setState(() {
      _loading = true;
      _searched = true;
    });
    final items = await StoreScope.read(context).catalog.products(query: q, sort: _sort);
    if (!mounted) return;
    setState(() {
      _results = items;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Container(
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              const Icon(Icons.search_rounded, size: 19, color: AppColors.muted),
              const SizedBox(width: 8),
              Expanded(
                child: Stack(
                  alignment: AlignmentDirectional.centerStart,
                  children: [
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _controller,
                      builder: (context, value, _) => value.text.isEmpty
                          ? Text(
                              t.t('search'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontFamily: 'Almarai',
                                  fontSize: 13.5,
                                  color: AppColors.muted),
                            )
                          : const SizedBox.shrink(),
                    ),
                    TextField(
                      key: const ValueKey('search-field'),
                      controller: _controller,
                      autofocus: true,
                      textInputAction: TextInputAction.search,
                      onSubmitted: _run,
                      style: const TextStyle(fontFamily: 'Almarai', fontSize: 13.5),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ),
              if (_searched)
                IconButton(
                  icon: const Icon(Icons.close_rounded, size: 17),
                  onPressed: () {
                    _controller.clear();
                    setState(() {
                      _results = [];
                      _searched = false;
                    });
                  },
                ),
              const SizedBox(width: 4),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => _run(_controller.text), child: Text(t.t('searchShort'))),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: AppColors.plum))
          : !_searched
              ? ListView(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                  children: [
                    Text(t.t('bestSellers'),
                        style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final s in _suggested)
                          GestureDetector(
                            onTap: () {
                              _controller.text = s;
                              _run(s);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.line),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.north_west_rounded,
                                      size: 13, color: AppColors.muted),
                                  const SizedBox(width: 6),
                                  Text(s,
                                      style: const TextStyle(
                                          fontFamily: 'Almarai', fontSize: 12.5)),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                )
              : _results.isEmpty
                  ? EmptyState(
                      icon: Icons.search_off_rounded,
                      title: t.t('noResults'),
                      hint: t.t('tryOther'),
                    )
                  : Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 10, 20, 4),
                          child: Row(
                            children: [
                              Text('${_results.length} ${t.t('results')}',
                                  style: Theme.of(context).textTheme.bodySmall),
                              const Spacer(),
                              DropdownButton<String>(
                                value: _sort,
                                underline: const SizedBox.shrink(),
                                style: const TextStyle(
                                    fontFamily: 'Almarai',
                                    fontSize: 12.5,
                                    color: AppColors.ink),
                                items: [
                                  DropdownMenuItem(value: 'newest', child: Text(t.t('sortNewest'))),
                                  DropdownMenuItem(value: 'priceAsc', child: Text(t.t('sortPriceLow'))),
                                  DropdownMenuItem(value: 'priceDesc', child: Text(t.t('sortPriceHigh'))),
                                  DropdownMenuItem(value: 'rating', child: Text(t.t('sortRating'))),
                                ],
                                onChanged: (v) {
                                  if (v == null) return;
                                  setState(() => _sort = v);
                                  _run(_controller.text);
                                },
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: GridView.builder(
                            padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.56,
                            ),
                            itemCount: _results.length,
                            itemBuilder: (context, i) => ProductCard(
                              product: _results[i],
                              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                                  builder: (_) => ProductScreen(productId: _results[i].id))),
                            ),
                          ),
                        ),
                      ],
                    ),
    );
  }
}
