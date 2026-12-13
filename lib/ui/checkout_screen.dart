import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../data/models.dart';
import '../data/repositories.dart';
import '../state/store_state.dart';
import 'order_result_screen.dart';
import 'widgets.dart';

class CheckoutScreen extends StatefulWidget {
  final int discount;
  const CheckoutScreen({super.key, this.discount = 0});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _gov = TextEditingController();
  final _city = TextEditingController();
  final _street = TextEditingController();
  final _notes = TextEditingController();
  String _payment = 'cod';
  List<CartLine> _lines = [];
  bool _loading = true;
  bool _placing = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final state = StoreScope.read(context);
    final lines = await state.cart.lines();
    final addr = await state.account.defaultAddress();
    if (addr != null) {
      _name.text = addr.name;
      _phone.text = addr.phone;
      _gov.text = addr.governorate;
      _city.text = addr.city;
      _street.text = addr.street;
    }
    if (!mounted) return;
    setState(() {
      _lines = lines;
      _loading = false;
    });
  }

  int get _subtotal => _lines.fold<int>(0, (s, l) => s + l.lineTotal);
  int get _shipping => OrderRepository.shippingFor(_subtotal);

  Future<void> _place() async {
    final state = StoreScope.read(context);
    final t = state.l10n;
    if (_name.text.trim().isEmpty ||
        _phone.text.trim().isEmpty ||
        _gov.text.trim().isEmpty ||
        _street.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(t.t('fillRequired'))));
      return;
    }
    setState(() => _placing = true);
    final order = await state.orders.place(
      lines: _lines,
      name: _name.text.trim(),
      phone: _phone.text.trim(),
      governorate: _gov.text.trim(),
      city: _city.text.trim(),
      street: _street.text.trim(),
      notes: _notes.text.trim(),
      payment: _payment,
      discount: widget.discount,
    );
    await state.refreshCart();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => OrderResultScreen(orderId: order.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final ar = state.isAr;
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: AppColors.plum)));
    }
    final total = _subtotal + _shipping - widget.discount;
    return Scaffold(
      appBar: AppBar(title: Text(t.t('checkout'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
        children: [
          _card(
            title: t.t('deliveryAddress'),
            child: Column(
              children: [
                TextField(controller: _name, decoration: InputDecoration(hintText: t.t('fullName'))),
                const SizedBox(height: 10),
                TextField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(hintText: t.t('phone'))),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                        child: TextField(
                            controller: _gov,
                            decoration: InputDecoration(hintText: t.t('governorate')))),
                    const SizedBox(width: 10),
                    Expanded(
                        child: TextField(
                            controller: _city,
                            decoration: InputDecoration(hintText: t.t('city')))),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(controller: _street, decoration: InputDecoration(hintText: t.t('street'))),
                const SizedBox(height: 10),
                TextField(
                    controller: _notes,
                    decoration: InputDecoration(hintText: '${t.t('notes')} — ${t.t('optional')}')),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _card(
            title: t.t('payment'),
            child: Column(
              children: [
                _payTile('cod', t.t('cod'), t.t('codHint'), Icons.payments_outlined),
                _payTile('card', t.t('card'), t.t('cardHint'), Icons.credit_card_rounded),
                _payTile('wallet', t.t('wallet'), t.t('walletHint'), Icons.account_balance_wallet_outlined),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _card(
            title: t.t('orderSummary'),
            child: Column(
              children: [
                for (final l in _lines)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(l.product.image,
                              width: 44, height: 52, fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  Container(width: 44, height: 52, color: AppColors.lilac)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.product.name(ar),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.ink)),
                              Text('${l.qty} × ${formatEgp(l.product.price, en: !ar)}',
                                  style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ),
                        Text(formatEgp(l.lineTotal, en: !ar),
                            style: const TextStyle(
                                fontFamily: 'Almarai',
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink)),
                      ],
                    ),
                  ),
                const Divider(height: 18, color: AppColors.line),
                _sumRow(t.t('subtotal'), formatEgp(_subtotal, en: !ar)),
                const SizedBox(height: 6),
                _sumRow(t.t('shipping'),
                    _shipping == 0 ? t.t('free') : formatEgp(_shipping, en: !ar)),
                if (widget.discount > 0) ...[
                  const SizedBox(height: 6),
                  _sumRow(t.t('discount'), '- ${formatEgp(widget.discount, en: !ar)}',
                      color: AppColors.coral),
                ],
                const Divider(height: 18, color: AppColors.line),
                _sumRow(t.t('total'), formatEgp(total, en: !ar), big: true),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(
            key: const ValueKey('place-order'),
            onPressed: _placing ? null : _place,
            child: _placing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : Text('${t.t('placeOrder')} · ${formatEgp(total, en: !ar)}'),
          ),
        ],
      ),
    );
  }

  Widget _card({required String title, required Widget child}) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            child,
          ],
        ),
      );

  Widget _payTile(String value, String title, String sub, IconData icon) {
    final active = _payment == value;
    return GestureDetector(
      key: ValueKey('pay-$value'),
      onTap: () => setState(() => _payment = value),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: active ? AppColors.lilac : AppColors.sand,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: active ? AppColors.plum : AppColors.line),
        ),
        child: Row(
          children: [
            Icon(icon, size: 19, color: AppColors.plum),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontFamily: 'Almarai',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink)),
                Text(sub, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
            const Spacer(),
            Icon(active ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                size: 18, color: active ? AppColors.plum : AppColors.muted),
          ],
        ),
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
