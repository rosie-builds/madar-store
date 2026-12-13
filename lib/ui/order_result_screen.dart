import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'order_detail_screen.dart';
import 'widgets.dart';

class OrderResultScreen extends StatefulWidget {
  final String orderId;
  const OrderResultScreen({super.key, required this.orderId});
  @override
  State<OrderResultScreen> createState() => _OrderResultScreenState();
}

class _OrderResultScreenState extends State<OrderResultScreen> {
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
    return Scaffold(
      body: SafeArea(
        child: o == null
            ? const Center(child: CircularProgressIndicator(color: AppColors.plum))
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Spacer(),
                    Container(
                      width: 96,
                      height: 96,
                      decoration: const BoxDecoration(
                          color: AppColors.success, shape: BoxShape.circle),
                      child: const Icon(Icons.check_rounded, size: 48, color: Colors.white),
                    ),
                    const SizedBox(height: 24),
                    Text(t.t('orderPlaced'),
                        style: Theme.of(context).textTheme.displaySmall,
                        textAlign: TextAlign.center),
                    const SizedBox(height: 8),
                    Text(t.t('orderPlacedHint'),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.line),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(t.t('orderNumber'),
                                  style: Theme.of(context).textTheme.bodySmall),
                              const Spacer(),
                              Text(o.code,
                                  style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.ink)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(t.t('total'), style: Theme.of(context).textTheme.bodySmall),
                              const Spacer(),
                              Text(formatEgp(o.total, en: !ar),
                                  style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.ink)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(t.t('payment'), style: Theme.of(context).textTheme.bodySmall),
                              const Spacer(),
                              Text(o.payment == 'cod' ? t.t('cod') : t.t('card'),
                                  style: const TextStyle(
                                      fontFamily: 'Almarai',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.ink)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (_) => OrderDetailScreen(orderId: o.id))),
                        child: Text(t.t('trackOrder')),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context)
                            .popUntil((route) => route.isFirst),
                        child: Text(t.t('backHome')),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
