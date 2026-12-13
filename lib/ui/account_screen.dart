import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../state/store_state.dart';
import 'addresses_screen.dart';
import 'orders_screen.dart';
import 'settings_screen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});
  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  int _orders = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final n = await StoreScope.read(context).orders.openCount();
    if (mounted) setState(() => _orders = n);
  }

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    final ar = state.isAr;
    final addr = state.defaultAddress;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
          children: [
            Text(t.t('account'), style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.plum,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.person_rounded, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          addr?.name ?? t.t('guest'),
                          style: const TextStyle(
                              fontFamily: 'ElMessiri',
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              color: Colors.white),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          addr == null ? t.t('signInHint') : ltr(addr.phone),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontFamily: 'Almarai',
                              fontSize: 11.5,
                              height: 1.4,
                              color: Colors.white.withValues(alpha: 0.8)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                _stat(t.t('ordersCount'), '$_orders', Icons.receipt_long_rounded),
                const SizedBox(width: 12),
                _stat(t.t('savedCount'), '${state.favIds.length}', Icons.favorite_rounded),
                const SizedBox(width: 12),
                _stat(t.t('cart'), '${state.cartCount}', Icons.shopping_bag_rounded),
              ],
            ),
            const SizedBox(height: 22),
            _row(
              icon: Icons.receipt_long_rounded,
              label: t.t('orders'),
              onTap: () async {
                await Navigator.of(context)
                    .push(MaterialPageRoute(builder: (_) => const OrdersScreen()));
                _load();
              },
            ),
            _row(
              icon: Icons.location_on_outlined,
              label: t.t('addresses'),
              trailing: addr == null ? null : (ar ? addr.city : addr.city),
              onTap: () async {
                await Navigator.of(context)
                    .push(MaterialPageRoute(builder: (_) => const AddressesScreen()));
                await state.refresh();
              },
            ),
            _row(
              icon: Icons.settings_outlined,
              label: t.t('settings'),
              trailing: ar ? t.t('arabic') : t.t('english'),
              onTap: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const SettingsScreen())),
            ),
            _row(
              icon: Icons.info_outline_rounded,
              label: t.t('about'),
              onTap: () => showAboutDialog(
                context: context,
                applicationName: 'MADAR — مَدار',
                applicationVersion: '1.0.0',
                children: [
                  const SizedBox(height: 12),
                  Text(t.t('aboutBody'), style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.line),
              ),
              child: Row(
                children: [
                  const Icon(Icons.cloud_off_rounded, size: 20, color: AppColors.plum),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      ar
                          ? 'كل حاجة شغالة أوفلاين على داتابيز التليفون'
                          : 'Everything runs offline on the device database',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String label, String value, IconData icon) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            children: [
              Icon(icon, size: 18, color: AppColors.plum),
              const SizedBox(height: 6),
              Text(value,
                  style: const TextStyle(
                      fontFamily: 'Almarai',
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink)),
              Text(label,
                  style: const TextStyle(
                      fontFamily: 'Almarai', fontSize: 10.5, color: AppColors.muted)),
            ],
          ),
        ),
      );

  Widget _row({
    required IconData icon,
    required String label,
    String? trailing,
    required VoidCallback onTap,
  }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.line),
            ),
            child: Row(
              children: [
                Icon(icon, size: 19, color: AppColors.plum),
                const SizedBox(width: 12),
                Text(label,
                    style: const TextStyle(
                        fontFamily: 'Almarai',
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink)),
                const Spacer(),
                if (trailing != null)
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 130),
                    child: Text(trailing,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall),
                  ),
                const SizedBox(width: 6),
                const Icon(Icons.chevron_left_rounded, size: 18, color: AppColors.muted),
              ],
            ),
          ),
        ),
      );
}
