import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../state/store_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final t = state.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(t.t('settings'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
        children: [
          Text(t.t('language'),
              style: const TextStyle(
                  fontFamily: 'Almarai',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.muted)),
          const SizedBox(height: 10),
          _langTile(
            context,
            label: t.t('arabic'),
            sub: 'العربية — RTL',
            active: state.isAr,
            onTap: () => state.setLocale(true),
          ),
          const SizedBox(height: 10),
          _langTile(
            context,
            label: t.t('english'),
            sub: 'English — LTR',
            active: !state.isAr,
            onTap: () => state.setLocale(false),
          ),
          const SizedBox(height: 24),
          Text(t.t('about'),
              style: const TextStyle(
                  fontFamily: 'Almarai',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.muted)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.info_outline_rounded, size: 18, color: AppColors.plum),
                    const SizedBox(width: 8),
                    Text('MADAR — مَدار',
                        style: Theme.of(context).textTheme.titleMedium),
                    const Spacer(),
                    Text('1.0.0', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 10),
                Text(t.t('aboutBody'), style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _langTile(BuildContext context,
      {required String label,
      required String sub,
      required bool active,
      required VoidCallback onTap}) {
    return InkWell(
      key: ValueKey('lang-$label'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: active ? AppColors.lilac : AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: active ? AppColors.plum : AppColors.line),
        ),
        child: Row(
          children: [
            Text(label,
                style: const TextStyle(
                    fontFamily: 'Almarai',
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink)),
            const SizedBox(width: 10),
            Text(sub, style: Theme.of(context).textTheme.bodySmall),
            const Spacer(),
            Icon(active ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                size: 19, color: active ? AppColors.plum : AppColors.muted),
          ],
        ),
      ),
    );
  }
}
