import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'category_screen.dart';
import 'widgets.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});
  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  List<Category> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await StoreScope.read(context).catalog.categories();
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
    final ar = state.isAr;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 4),
              child: Text(t.t('categories'), style: Theme.of(context).textTheme.displaySmall),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
              child: Text(t.t('tagline'),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted)),
            ),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator(color: AppColors.plum))
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.15,
                      ),
                      itemCount: _items.length,
                      itemBuilder: (context, i) {
                        final c = _items[i];
                        return GestureDetector(
                          key: ValueKey('category-tile-${c.id}'),
                          onTap: () => Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => CategoryScreen(category: c))),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: i.isEven ? AppColors.surface : AppColors.lilac,
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(color: AppColors.line),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: AppColors.plum,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Icon(categoryIcon(c.icon), size: 22, color: Colors.white),
                                ),
                                const Spacer(),
                                Text(c.name(ar),
                                    style: const TextStyle(
                                        fontFamily: 'ElMessiri',
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.ink)),
                                const SizedBox(height: 2),
                                Text(
                                  ar ? '${c.count} منتج' : '${c.count} items',
                                  style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 11.5,
                                      color: AppColors.muted),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
