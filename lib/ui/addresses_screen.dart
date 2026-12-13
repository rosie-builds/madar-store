import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../data/models.dart';
import '../state/store_state.dart';
import 'widgets.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});
  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  List<Address> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await StoreScope.read(context).account.addresses();
    if (!mounted) return;
    setState(() {
      _items = list;
      _loading = false;
    });
  }

  Future<void> _edit([Address? existing]) async {
    final state = StoreScope.read(context);
    final t = state.l10n;
    final label = TextEditingController(text: existing?.label ?? '');
    final name = TextEditingController(text: existing?.name ?? '');
    final phone = TextEditingController(text: existing?.phone ?? '');
    final gov = TextEditingController(text: existing?.governorate ?? '');
    final city = TextEditingController(text: existing?.city ?? '');
    final street = TextEditingController(text: existing?.street ?? '');
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.sand,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
            left: 20, right: 20, top: 20, bottom: MediaQuery.of(ctx).viewInsets.bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(existing == null ? t.t('addAddress') : t.t('addresses'),
                style: Theme.of(ctx).textTheme.headlineSmall),
            const SizedBox(height: 14),
            _field(label, t.t('profile')),
            const SizedBox(height: 10),
            _field(name, t.t('fullName')),
            const SizedBox(height: 10),
            _field(phone, t.t('phone'), keyboard: TextInputType.phone, ltr: true),
            const SizedBox(height: 10),
            _field(gov, t.t('governorate')),
            const SizedBox(height: 10),
            _field(city, t.t('city')),
            const SizedBox(height: 10),
            _field(street, t.t('street')),
            const SizedBox(height: 18),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(t.t('save')),
            ),
          ],
        ),
      ),
    );
    if (ok != true) return;
    await state.account.saveAddress(Address(
      id: existing?.id,
      label: label.text.trim().isEmpty ? (state.isAr ? 'عنوان' : 'Address') : label.text.trim(),
      name: name.text.trim(),
      phone: phone.text.trim(),
      governorate: gov.text.trim(),
      city: city.text.trim(),
      street: street.text.trim(),
      isDefault: existing?.isDefault ?? _items.isEmpty,
    ));
    await state.refresh();
    _load();
  }

  Widget _field(TextEditingController c, String hint, {TextInputType? keyboard, bool ltr = false}) =>
      TextField(
        controller: c,
        keyboardType: keyboard,
        textDirection: ltr ? TextDirection.ltr : null,
        textAlign: ltr ? TextAlign.right : TextAlign.start,
        decoration: InputDecoration(hintText: hint),
      );

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(t.t('addresses'))),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.plum,
        onPressed: () => _edit(),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(t.t('addAddress'),
            style: const TextStyle(
                fontFamily: 'Almarai', fontWeight: FontWeight.w700, color: Colors.white)),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: AppColors.plum))
          : _items.isEmpty
              ? EmptyState(
                  icon: Icons.location_off_outlined,
                  title: t.t('addresses'),
                  hint: t.t('signInHint'),
                  actionLabel: t.t('addAddress'),
                  onAction: () => _edit(),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
                  itemCount: _items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final a = _items[i];
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: a.isDefault ? AppColors.plum : AppColors.line),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_on_rounded,
                                  size: 17, color: AppColors.plum),
                              const SizedBox(width: 6),
                              Text(a.label,
                                  style: const TextStyle(
                                      fontFamily: 'ElMessiri',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.ink)),
                              const SizedBox(width: 8),
                              if (a.isDefault)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.lilac,
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                  child: Text(t.t('default'),
                                      style: const TextStyle(
                                          fontFamily: 'Almarai',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.plum)),
                                ),
                              const Spacer(),
                              IconButton(
                                onPressed: () => _edit(a),
                                icon: const Icon(Icons.edit_outlined, size: 18),
                              ),
                              IconButton(
                                onPressed: () async {
                                  await state.account.deleteAddress(a.id!);
                                  await state.refresh();
                                  _load();
                                },
                                icon: const Icon(Icons.delete_outline_rounded,
                                    size: 18, color: AppColors.danger),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text('${a.name} · ${ltr(a.phone)}',
                              style: Theme.of(context).textTheme.bodySmall),
                          const SizedBox(height: 4),
                          Text('${a.governorate} — ${a.city} — ${a.street}',
                              style: Theme.of(context).textTheme.bodyMedium),
                        ],
                      ),
                    );
                  },
                ),
    );
  }
}
