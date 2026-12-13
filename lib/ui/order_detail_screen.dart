import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'widgets.dart';

class OrderDetailScreen extends StatefulWidget {
  final String orderId;
  const OrderDetailScreen({super.key, required this.orderId});
  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  Order? _order;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final o = await StoreScope.read(context).orders.byId(widget.orderId);
    if (mounted) setState(() => _order = o);
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final ar = state.isAr;
    final o = _order;
    if (o == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator(color: AppColors.plum)));
    }
    final current = statusIndex(o.status);
    return Scaffold(
      appBar: AppBar(title: Text(t.t('orderDetails'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.plum,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(o.code,
                        style: const TextStyle(
                            fontFamily: 'ElMessiri',
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    const Spacer(),
                    Text(statusLabel(t, o.status),
                        style: const TextStyle(
                            fontFamily: 'Almarai',
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: AppColors.coral)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${formatDate(o.placedAt, en: !ar)} · ${formatTime(o.placedAt)}',
                  style: TextStyle(
                      fontFamily: 'Almarai',
                      fontSize: 11.5,
                      color: Colors.white.withValues(alpha: 0.75)),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Icon(Icons.local_shipping_outlined,
                        size: 16, color: Colors.white.withValues(alpha: 0.8)),
                    const SizedBox(width: 6),
                    Text(
                      o.status == 'delivered'
                          ? (ar ? 'اتسلم في ${formatDate(o.placedAt.add(const Duration(days: 2)), en: false)}' : 'Delivered')
                          : t.t('estimate'),
                      style: TextStyle(
                          fontFamily: 'Almarai',
                          fontSize: 11.5,
                          color: Colors.white.withValues(alpha: 0.9)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(t.t('trackingTimeline'), style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              children: [
                for (var i = 0; i < orderFlow.length; i++)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: i <= current ? AppColors.plum : AppColors.sand,
                              border: Border.all(
                                  color: i <= current ? AppColors.plum : AppColors.line),
                            ),
                            child: i <= current
                                ? const Icon(Icons.check_rounded,
                                    size: 13, color: Colors.white)
                                : null,
                          ),
                          if (i < orderFlow.length - 1)
                            Container(
                              width: 2,
                              height: 34,
                              color: i < current ? AppColors.plum : AppColors.line,
                            ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                statusLabel(t, orderFlow[i]),
                                style: TextStyle(
                                  fontFamily: 'Almarai',
                                  fontSize: 13,
                                  fontWeight: i <= current ? FontWeight.w800 : FontWeight.w400,
                                  color: i <= current ? AppColors.ink : AppColors.muted,
                                ),
                              ),
                              if (i < orderFlow.length - 1) const SizedBox(height: 26),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(t.t('items'), style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          for (final item in o.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.line),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(item.image,
                          width: 54, height: 64, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Container(width: 54, height: 64, color: AppColors.lilac)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name(ar),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontFamily: 'Almarai',
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink)),
                          const SizedBox(height: 3),
                          Text(
                            [
                              if (item.size.isNotEmpty) '${t.t('size')} ${item.size}',
                              if (item.colorAr.isNotEmpty) item.color(ar),
                              '×${item.qty}',
                            ].join(' · '),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Text(formatEgp(item.unitPrice * item.qty, en: !ar),
                        style: const TextStyle(
                            fontFamily: 'Almarai',
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink)),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              children: [
                _row(t.t('subtotal'), formatEgp(o.subtotal, en: !ar)),
                const SizedBox(height: 6),
                _row(t.t('shipping'),
                    o.shipping == 0 ? t.t('free') : formatEgp(o.shipping, en: !ar)),
                if (o.discount > 0) ...[
                  const SizedBox(height: 6),
                  _row(t.t('discount'), '- ${formatEgp(o.discount, en: !ar)}',
                      color: AppColors.coral),
                ],
                const Divider(height: 18, color: AppColors.line),
                _row(t.t('total'), formatEgp(o.total, en: !ar), big: true),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.t('deliveryAddress'),
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text('${o.name} · ${ltr(o.phone)}', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 2),
                Text('${o.governorate} — ${o.city} — ${o.street}',
                    style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.payments_outlined, size: 16, color: AppColors.muted),
                    const SizedBox(width: 6),
                    Text(o.payment == 'cod' ? t.t('cod') : t.t('card'),
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {bool big = false, Color? color}) => Row(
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
