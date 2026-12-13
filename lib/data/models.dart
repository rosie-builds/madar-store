class Category {
  final String id;
  final String nameAr;
  final String nameEn;
  final String icon;
  final int count;
  Category({required this.id, required this.nameAr, required this.nameEn, required this.icon, this.count = 0});
  String name(bool ar) => ar ? nameAr : nameEn;
  factory Category.fromMap(Map<String, Object?> m) => Category(
        id: m['id'] as String,
        nameAr: m['name_ar'] as String,
        nameEn: m['name_en'] as String,
        icon: m['icon'] as String,
        count: (m['item_count'] as int?) ?? 0,
      );
}

class Product {
  final String id;
  final String categoryId;
  final String nameAr;
  final String nameEn;
  final String brandAr;
  final String brandEn;
  final String descAr;
  final String descEn;
  final int price;
  final int? oldPrice;
  final String image;
  final double rating;
  final int reviews;
  final int stock;
  final String badgeAr;
  final String badgeEn;
  final int createdAt;

  Product({
    required this.id,
    required this.categoryId,
    required this.nameAr,
    required this.nameEn,
    required this.brandAr,
    required this.brandEn,
    required this.descAr,
    required this.descEn,
    required this.price,
    required this.oldPrice,
    required this.image,
    required this.rating,
    required this.reviews,
    required this.stock,
    required this.badgeAr,
    required this.badgeEn,
    required this.createdAt,
  });

  String name(bool ar) => ar ? nameAr : nameEn;
  String brand(bool ar) => ar ? brandAr : brandEn;
  String desc(bool ar) => ar ? descAr : descEn;
  String badge(bool ar) => ar ? badgeAr : badgeEn;
  bool get hasBadge => badgeAr.isNotEmpty;
  bool get discounted => oldPrice != null && oldPrice! > price;
  int get discountPercent => discounted ? (((oldPrice! - price) / oldPrice!) * 100).round() : 0;
  int get saving => discounted ? oldPrice! - price : 0;

  factory Product.fromMap(Map<String, Object?> m) => Product(
        id: m['id'] as String,
        categoryId: m['category_id'] as String,
        nameAr: m['name_ar'] as String,
        nameEn: m['name_en'] as String,
        brandAr: m['brand_ar'] as String,
        brandEn: m['brand_en'] as String,
        descAr: m['desc_ar'] as String,
        descEn: m['desc_en'] as String,
        price: m['price'] as int,
        oldPrice: m['old_price'] as int?,
        image: m['image'] as String,
        rating: (m['rating'] as num).toDouble(),
        reviews: m['reviews'] as int,
        stock: m['stock'] as int,
        badgeAr: (m['badge_ar'] as String?) ?? '',
        badgeEn: (m['badge_en'] as String?) ?? '',
        createdAt: m['created_at'] as int,
      );
}

class Variant {
  final int id;
  final String productId;
  final String kind;
  final String valueAr;
  final String valueEn;
  final String hex;
  final int stock;
  Variant({
    required this.id,
    required this.productId,
    required this.kind,
    required this.valueAr,
    required this.valueEn,
    required this.hex,
    required this.stock,
  });
  String value(bool ar) => ar ? valueAr : valueEn;
  factory Variant.fromMap(Map<String, Object?> m) => Variant(
        id: m['id'] as int,
        productId: m['product_id'] as String,
        kind: m['kind'] as String,
        valueAr: m['value_ar'] as String,
        valueEn: m['value_en'] as String,
        hex: (m['hex'] as String?) ?? '',
        stock: m['stock'] as int,
      );
}

class CartLine {
  final int id;
  final Product product;
  final String size;
  final String colorHex;
  final String colorAr;
  final String colorEn;
  final int qty;
  CartLine({
    required this.id,
    required this.product,
    required this.size,
    required this.colorHex,
    required this.colorAr,
    required this.colorEn,
    required this.qty,
  });
  int get lineTotal => product.price * qty;
  String color(bool ar) => ar ? colorAr : colorEn;
  factory CartLine.fromMap(Map<String, Object?> m) => CartLine(
        id: (m['cart_id'] ?? m['id']) as int,
        product: Product.fromMap(m),
        size: (m['size'] as String?) ?? '',
        colorHex: (m['color_hex'] as String?) ?? '',
        colorAr: (m['color_ar'] as String?) ?? '',
        colorEn: (m['color_en'] as String?) ?? '',
        qty: m['qty'] as int,
      );
}

class OrderItem {
  final int id;
  final String orderId;
  final String productId;
  final String nameAr;
  final String nameEn;
  final String image;
  final String size;
  final String colorAr;
  final String colorEn;
  final int qty;
  final int unitPrice;
  OrderItem({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.nameAr,
    required this.nameEn,
    required this.image,
    required this.size,
    required this.colorAr,
    required this.colorEn,
    required this.qty,
    required this.unitPrice,
  });
  String name(bool ar) => ar ? nameAr : nameEn;
  String color(bool ar) => ar ? colorAr : colorEn;
  factory OrderItem.fromMap(Map<String, Object?> m) => OrderItem(
        id: m['id'] as int,
        orderId: m['order_id'] as String,
        productId: m['product_id'] as String,
        nameAr: m['name_ar'] as String,
        nameEn: m['name_en'] as String,
        image: m['image'] as String,
        size: (m['size'] as String?) ?? '',
        colorAr: (m['color_ar'] as String?) ?? '',
        colorEn: (m['color_en'] as String?) ?? '',
        qty: m['qty'] as int,
        unitPrice: m['unit_price'] as int,
      );
}

class OrderEvent {
  final String status;
  final int at;
  OrderEvent({required this.status, required this.at});
  factory OrderEvent.fromMap(Map<String, Object?> m) =>
      OrderEvent(status: m['status'] as String, at: m['at'] as int);
}

class Order {
  final String id;
  final String code;
  final int createdAt;
  final String status;
  final int subtotal;
  final int shipping;
  final int discount;
  final int total;
  final String name;
  final String phone;
  final String governorate;
  final String city;
  final String street;
  final String notes;
  final String payment;
  final int itemCount;
  final List<OrderItem> items;
  final List<OrderEvent> events;

  Order({
    required this.id,
    required this.code,
    required this.createdAt,
    required this.status,
    required this.subtotal,
    required this.shipping,
    required this.discount,
    required this.total,
    required this.name,
    required this.phone,
    required this.governorate,
    required this.city,
    required this.street,
    required this.notes,
    required this.payment,
    this.itemCount = 0,
    this.items = const [],
    this.events = const [],
  });

  DateTime get placedAt => DateTime.fromMillisecondsSinceEpoch(createdAt);
  int get units => items.isEmpty ? itemCount : items.fold<int>(0, (s, i) => s + i.qty);

  Order copyWith({List<OrderItem>? items, List<OrderEvent>? events}) => Order(
        id: id,
        code: code,
        createdAt: createdAt,
        status: status,
        subtotal: subtotal,
        shipping: shipping,
        discount: discount,
        total: total,
        name: name,
        phone: phone,
        governorate: governorate,
        city: city,
        street: street,
        notes: notes,
        payment: payment,
        itemCount: itemCount,
        items: items ?? this.items,
        events: events ?? this.events,
      );

  factory Order.fromMap(Map<String, Object?> m) => Order(
        id: m['id'] as String,
        code: m['code'] as String,
        createdAt: m['created_at'] as int,
        status: m['status'] as String,
        subtotal: m['subtotal'] as int,
        shipping: m['shipping'] as int,
        discount: (m['discount'] as int?) ?? 0,
        total: m['total'] as int,
        name: m['name'] as String,
        phone: m['phone'] as String,
        governorate: m['governorate'] as String,
        city: m['city'] as String,
        street: m['street'] as String,
        notes: (m['notes'] as String?) ?? '',
        payment: m['payment'] as String,
        itemCount: (m['item_count'] as int?) ?? 0,
      );
}

class Address {
  final int? id;
  final String label;
  final String name;
  final String phone;
  final String governorate;
  final String city;
  final String street;
  final bool isDefault;
  Address({
    this.id,
    required this.label,
    required this.name,
    required this.phone,
    required this.governorate,
    required this.city,
    required this.street,
    this.isDefault = false,
  });
  factory Address.fromMap(Map<String, Object?> m) => Address(
        id: m['id'] as int,
        label: m['label'] as String,
        name: m['name'] as String,
        phone: m['phone'] as String,
        governorate: m['governorate'] as String,
        city: m['city'] as String,
        street: m['street'] as String,
        isDefault: (m['is_default'] as int) == 1,
      );
  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'label': label,
        'name': name,
        'phone': phone,
        'governorate': governorate,
        'city': city,
        'street': street,
        'is_default': isDefault ? 1 : 0,
      };
}
