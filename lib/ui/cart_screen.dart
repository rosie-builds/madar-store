import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../data/models.dart';
import '../data/repositories.dart';
import '../state/store_state.dart';
import 'checkout_screen.dart';
import 'product_screen.dart';
import 'widgets.dart';

class CartScreen extends StatefulWidget {
  final bool showBack;
  const CartScreen({super.key, this.showBack = true});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<CartLine> _lines = [];
  bool _loading = true;
  int _discount = 0;
  final _coupon = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final state = StoreScope.read(context);
    final lines = await state.cart.lines();
    if (!mounted) return;
    setState(() {
      _lines = lines;
      _loading = false;
    });
    await state.refreshCart();
  }

  int get _subtotal => _lines.fold<int>(0, (s, l) => s + l.lineTotal);
  int get _shipping => OrderRepository.shippingFor(_subtotal);

  void _applyCoupon() {
    final t = StoreScope.read(context).l10n;
    final code = _coupon.text.trim().toUpperCase();
    setState(() {
      if (code == 'MADAR10') {
        _discount = (_subtotal * 0.10).round();
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(t.t('couponOk'))));
      } else {
        _discount = 0;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(t.t('couponBad'))));
      }
    });
  }

  Future<void> _changeQty(CartLine line, int qty) async {
    await StoreScope.read(context).cart.setQty(line.id, qty);
    await _load();
  }

  Future<void> _remove(CartLine line) async {
    await StoreScope.read(context).cart.remove(line.id);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final ar = state.isAr;
    return Scaffold(
      appBar: widget.showBack ? AppBar(title: Text(t.t('cart'))) : null,
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: AppColors.plum))
          : _lines.isEmpty
              ? EmptyState(
                  icon: Icons.shopping_bag_outlined,
                  title: t.t('emptyCart'),
                  hint: t.t('emptyCartHint'),
                  actionLabel: t.t('continueShopping'),
                  onAction: () => Navigator.of(context).maybePop(),
                )
              : Column(
                  children: [
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                        itemCount: _lines.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, i) {
                          final line = _lines[i];
                          return Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.line),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () => Navigator.of(context).push(MaterialPageRoute(
                                      builder: (_) => ProductScreen(productId: line.product.id))),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Image.asset(line.product.image,
                                        width: 78, height: 92, fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Container(
                                            width: 78, height: 92, color: AppColors.lilac)),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(line.product.name(ar),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontFamily: 'Almarai',
                                              fontSize: 13,
                                              height: 1.35,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.ink)),
                                      const SizedBox(height: 4),
                                      Text(
                                        [
                                          if (line.size.isNotEmpty) '${t.t('size')} ${line.size}',
                                          if (line.colorHex.isNotEmpty) line.color(ar),
                                        ].join(' · '),
                                        style: Theme.of(context).textTheme.bodySmall,
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          QuantityStepper(
                                            qty: line.qty,
                                            onChanged: (v) => _changeQty(line, v),
                                            max: 10,
                                          ),
                                          const Spacer(),
                                          Text(
                                            formatEgp(line.lineTotal, en: !ar),
                                            style: const TextStyle(
                                                fontFamily: 'Almarai',
                                                fontSize: 14,
                                                fontWeight: FontWeight.w800,
                                                color: AppColors.ink),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => _remove(line),
                                  icon: const Icon(Icons.close_rounded,
                                      size: 17, color: AppColors.muted),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                      decoration: const BoxDecoration(
                        color: AppColors.surface,
                        border: Border(top: BorderSide(color: AppColors.line)),
                      ),
                      child: SafeArea(
                        top: false,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _coupon,
                                    decoration: InputDecoration(
                                      hintText: t.t('couponHint'),
                                      prefixIcon: const Icon(Icons.local_offer_outlined, size: 18),
                                      contentPadding:
                                          const EdgeInsets.symmetric(vertical: 12),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SizedBox(
                                  height: 46,
                                  child: FilledButton(
                                    style: FilledButton.styleFrom(
                                        backgroundColor: AppColors.lilac,
                                        foregroundColor: AppColors.plum),
                                    onPressed: _applyCoupon,
                                    child: Text(t.t('apply')),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _sumRow(t.t('subtotal'), formatEgp(_subtotal, en: !ar)),
                            const SizedBox(height: 6),
                            _sumRow(
                              t.t('shipping'),
                              _shipping == 0 ? t.t('free') : formatEgp(_shipping, en: !ar),
                            ),
                            if (_discount > 0) ...[
                              const SizedBox(height: 6),
                              _sumRow(t.t('discount'), '- ${formatEgp(_discount, en: !ar)}',
                                  color: AppColors.coral),
                            ],
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: Divider(height: 1, color: AppColors.line),
                            ),
                            _sumRow(
                              t.t('total'),
                              formatEgp(_subtotal + _shipping - _discount, en: !ar),
                              big: true,
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                key: const ValueKey('checkout-button'),
                                onPressed: () async {
                                  await Navigator.of(context).push(MaterialPageRoute(
                                    builder: (_) => CheckoutScreen(discount: _discount),
                                  ));
                                  _load();
                                },
                                child: Text(t.t('checkout')),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }

  Widget _sumRow(String label, String value, {bool big = false, Color? color}) => Row(
        children: [
          Text(label,
              style: TextStyle(
                  fontFamily: 'Almarai',
                  fontSize: big ? 15 : 12.5,
                  fontWeight: big ? FontWeight.w800 : FontWeight.w400,
                  color: big ? AppColors.ink : AppColors.muted)),
          const Spacer(),
          Text(value,
              style: TextStyle(
                  fontFamily: 'Almarai',
                  fontSize: big ? 16 : 13,
                  fontWeight: FontWeight.w800,
                  color: color ?? AppColors.ink)),
        ],
      );
}
