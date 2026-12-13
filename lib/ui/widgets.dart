import 'package:flutter/material.dart';

import '../core/colors.dart';
import '../core/money.dart';
import '../core/strings.dart';
import '../data/models.dart';
import '../state/store_state.dart';

/// MADAR wordmark: a coral dot inside a plum ring, then the name.
class BrandMark extends StatelessWidget {
  final double size;
  final bool onDark;
  const BrandMark({super.key, this.size = 34, this.onDark = false});

  @override
  Widget build(BuildContext context) {
    final color = onDark ? Colors.white : AppColors.plum;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: size * 0.09),
                ),
              ),
              Container(
                width: size * 0.34,
                height: size * 0.34,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.coral),
              ),
            ],
          ),
        ),
        SizedBox(width: size * 0.28),
        Text(
          'مَدار',
          style: TextStyle(
            fontFamily: 'ElMessiri',
            fontSize: size * 0.62,
            fontWeight: FontWeight.w700,
            color: color,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  const SectionHeader({super.key, required this.title, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Row(
        children: [
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const Spacer(),
          if (actionLabel != null)
            TextButton(
              onPressed: onAction,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(actionLabel!),
                  const SizedBox(width: 2),
                  const Icon(Icons.chevron_left, size: 18),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class RatingStars extends StatelessWidget {
  final double rating;
  final int reviews;
  final bool compact;
  const RatingStars({super.key, required this.rating, this.reviews = 0, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final full = rating.floor();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 5; i++)
          Icon(
            i < full ? Icons.star_rounded : Icons.star_outline_rounded,
            size: compact ? 13 : 16,
            color: AppColors.warn,
          ),
        const SizedBox(width: 4),
        Text(
          compact ? rating.toStringAsFixed(1) : '${rating.toStringAsFixed(1)} · $reviews',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class PriceTag extends StatelessWidget {
  final int price;
  final int? oldPrice;
  final double size;
  const PriceTag({super.key, required this.price, this.oldPrice, this.size = 15});

  @override
  Widget build(BuildContext context) {
    final ar = StoreScope.of(context).isAr;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          formatEgp(price, en: !ar),
          style: TextStyle(
            fontFamily: 'Almarai',
            fontSize: size,
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
          ),
        ),
        if (oldPrice != null && oldPrice! > price) ...[
          const SizedBox(width: 6),
          Text(
            formatEgp(oldPrice!, en: !ar),
            style: TextStyle(
              fontFamily: 'Almarai',
              fontSize: size - 3,
              color: AppColors.muted,
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ],
      ],
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final bool showFavorite;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.showFavorite = true,
  });

  @override
  Widget build(BuildContext context) {
    final state = StoreScope.of(context);
    final ar = state.isAr;
    final isFav = state.isFavorite(product.id);
    return GestureDetector(
      key: ValueKey('product-card-${product.id}'),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 4 / 5,
                  child: Image.asset(
                    product.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: AppColors.lilac),
                  ),
                ),
                if (product.discounted)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.coral,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Text(
                        '-${product.discountPercent}%',
                        style: const TextStyle(
                          fontFamily: 'Almarai',
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                if (showFavorite)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: _HeartButton(
                      active: isFav,
                      onTap: () => state.toggleFavorite(product.id),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.brand(ar).toUpperCase(),
                    style: const TextStyle(
                      fontFamily: 'Almarai',
                      fontSize: 10.5,
                      letterSpacing: 0.6,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    product.name(ar),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Almarai',
                      fontSize: 13,
                      height: 1.35,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 6),
                  RatingStars(rating: product.rating, reviews: product.reviews, compact: true),
                  const SizedBox(height: 6),
                  PriceTag(price: product.price, oldPrice: product.oldPrice, size: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeartButton extends StatelessWidget {
  final bool active;
  final VoidCallback onTap;
  const _HeartButton({required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          shape: BoxShape.circle,
        ),
        child: Icon(
          active ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 17,
          color: active ? AppColors.coral : AppColors.ink,
        ),
      ),
    );
  }
}

class QuantityStepper extends StatelessWidget {
  final int qty;
  final ValueChanged<int> onChanged;
  final int max;
  const QuantityStepper({super.key, required this.qty, required this.onChanged, this.max = 99});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.sand,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _btn(Icons.remove_rounded, qty > 1 ? () => onChanged(qty - 1) : null),
          SizedBox(
            width: 30,
            child: Text(
              '$qty',
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontFamily: 'Almarai', fontSize: 13.5, fontWeight: FontWeight.w800),
            ),
          ),
          _btn(Icons.add_rounded, qty < max ? () => onChanged(qty + 1) : null),
        ],
      ),
    );
  }

  Widget _btn(IconData icon, VoidCallback? onTap) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 32,
          height: 32,
          child: Icon(icon, size: 16, color: onTap == null ? AppColors.line : AppColors.ink),
        ),
      );
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String hint;
  final String? actionLabel;
  final VoidCallback? onAction;
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.hint,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: const BoxDecoration(color: AppColors.lilac, shape: BoxShape.circle),
              child: Icon(icon, size: 34, color: AppColors.plum),
            ),
            const SizedBox(height: 18),
            Text(title,
                style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(hint, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
            if (actionLabel != null) ...[
              const SizedBox(height: 20),
              FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class Pill extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const Pill({super.key, required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: active ? AppColors.plum : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: active ? AppColors.plum : AppColors.line),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Almarai',
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: active ? Colors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }
}

class CartIconButton extends StatelessWidget {
  final VoidCallback onTap;
  const CartIconButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final count = StoreScope.of(context).cartCount;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(onPressed: onTap, icon: const Icon(Icons.shopping_bag_outlined)),
        if (count > 0)
          Positioned(
            top: 6,
            right: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: AppColors.coral,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$count',
                style: const TextStyle(
                    fontFamily: 'Almarai',
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Colors.white),
              ),
            ),
          ),
      ],
    );
  }
}

class SkeletonGrid extends StatelessWidget {
  final int count;
  const SkeletonGrid({super.key, this.count = 4});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.58,
      ),
      itemCount: count,
      itemBuilder: (_, __) => Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.line),
        ),
      ),
    );
  }
}

IconData categoryIcon(String key) => switch (key) {
      'steps' => Icons.directions_walk_rounded,
      'work' => Icons.work_outline_rounded,
      'checkroom' => Icons.checkroom_rounded,
      'headphones' => Icons.headphones_rounded,
      'spa' => Icons.spa_rounded,
      'chair' => Icons.chair_alt_rounded,
      _ => Icons.category_outlined,
    };

String statusLabel(L10n t, String status) => t.t('status_$status');

int statusIndex(String status) => switch (status) {
      'placed' => 0,
      'confirmed' => 1,
      'preparing' => 2,
      'shipped' => 3,
      'delivered' => 4,
      _ => 0,
    };

const orderFlow = ['placed', 'confirmed', 'preparing', 'shipped', 'delivered'];
