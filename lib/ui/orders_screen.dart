import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'order_detail_screen.dart';
import 'widgets.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});
  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  List<Order> _orders = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await StoreScope.read(context).orders.list();
    if (!mounted) return;
    setState(() {
      _orders = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final ar = state.isAr;
    return Scaffold(
      appBar: AppBar(title: Text(t.t('orders'))),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: AppColors.plum))
          : _orders.isEmpty
              ? EmptyState(
                  icon: Icons.receipt_long_outlined,
                  title: t.t('emptyOrders'),
                  hint: t.t('emptyOrdersHint'),
                  actionLabel: t.t('continueShopping'),
                  onAction: () => Navigator.of(context).maybePop(),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  itemCount: _orders.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final o = _orders[i];
                    final active = o.status != 'delivered' && o.status != 'canceled';
                    return GestureDetector(
                      key: ValueKey('order-${o.id}'),
                      onTap: () async {
                        await Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) => OrderDetailScreen(orderId: o.id)));
                        _load();
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.line),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(o.code,
                                    style: const TextStyle(
                                        fontFamily: 'ElMessiri',
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.ink)),
                                const Spacer(),
                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? AppColors.coral.withValues(alpha: 0.12)
                                        : AppColors.success.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    statusLabel(t, o.status),
                                    style: TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w800,
                                      color: active ? AppColors.coral : AppColors.success,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${formatDate(o.placedAt, en: !ar)} · ${formatTime(o.placedAt)}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Text(
                                  ar
                                      ? '${o.units} قطعة'
                                      : '${o.units} item${o.units == 1 ? '' : 's'}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                const Spacer(),
                                Text(formatEgp(o.total, en: !ar),
                                    style: const TextStyle(
                                        fontFamily: 'Almarai',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.ink)),
                              ],
                            ),
                            if (active) ...[
                              const SizedBox(height: 12),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: LinearProgressIndicator(
                                  value: (statusIndex(o.status) + 1) / orderFlow.length,
                                  minHeight: 5,
                                  backgroundColor: AppColors.lilac,
                                  valueColor: const AlwaysStoppedAnimation(AppColors.coral),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
