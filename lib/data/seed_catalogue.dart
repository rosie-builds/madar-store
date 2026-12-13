/// Believable Egyptian catalogue used to seed the local database.
class SeedCategory {
  final String id;
  final String nameAr;
  final String nameEn;
  final String icon;
  const SeedCategory(this.id, this.nameAr, this.nameEn, this.icon);
}

const seedCategories = <SeedCategory>[
  SeedCategory('shoes', 'أحذية', 'Shoes', 'steps'),
  SeedCategory('bags', 'شنط', 'Bags', 'work'),
  SeedCategory('clothing', 'ملابس', 'Clothing', 'checkroom'),
  SeedCategory('tech', 'إلكترونيات', 'Electronics', 'headphones'),
  SeedCategory('beauty', 'عناية وجمال', 'Beauty', 'spa'),
  SeedCategory('home', 'المنزل', 'Home', 'chair'),
];

class SeedProduct {
  final String id;
  final String slug;
  final String cat;
  final String nameAr;
  final String nameEn;
  final String brand;
  final int price;
  final int? oldPrice;
  final String descAr;
  final String descEn;
  final String badgeAr;
  final String badgeEn;
  final double rating;
  final int reviews;
  final int stock;
  final List<String> sizes;
  final List<List<String>> colors;
  final int daysAgo;
  const SeedProduct({
    required this.id,
    required this.slug,
    required this.cat,
    required this.nameAr,
    required this.nameEn,
    required this.brand,
    required this.price,
    this.oldPrice,
    required this.descAr,
    required this.descEn,
    this.badgeAr = '',
    this.badgeEn = '',
    required this.rating,
    required this.reviews,
    required this.stock,
    this.sizes = const [],
    required this.colors,
    required this.daysAgo,
  });
}

const _shoeSizes = ['39', '40', '41', '42', '43', '44', '45'];
const _clothSizes = ['S', 'M', 'L', 'XL', 'XXL'];
const _jeansSizes = ['30', '32', '34', '36', '38'];

const seedProducts = <SeedProduct>[
  SeedProduct(
    id: 'p01', slug: 'sneakers-white', cat: 'shoes',
    nameAr: 'سنيكرز كتان أبيض', nameEn: 'White Canvas Sneakers', brand: 'MADAR Basics',
    price: 1850, oldPrice: 2300,
    descAr: 'سنيكرز قطن كتان بنعل مطاطي مرن، خفيف على القدم ومناسب للاستخدام اليومي. مقاسه مظبوط، فلو بين مقاسين خد الأكبر.',
    descEn: 'Canvas sneakers on a flexible rubber sole. Lightweight for everyday wear, true to size.',
    badgeAr: 'الأكثر مبيعًا', badgeEn: 'Best seller',
    rating: 4.6, reviews: 128, stock: 42, sizes: _shoeSizes,
    colors: [['#F2EFE9', 'أبيض', 'White'], ['#D9CFC2', 'كريمي', 'Cream']], daysAgo: 2,
  ),
  SeedProduct(
    id: 'p02', slug: 'sneakers-black', cat: 'shoes',
    nameAr: 'حذاء جري أسود خفيف', nameEn: 'Light Running Shoe', brand: 'STRIKE',
    price: 2450, oldPrice: 2900,
    descAr: 'حذاء جري بنعل EVA مرن وتهوية على الجنب. مناسب للمشي الطويل والجري الخفيف، ووزنه ٢٤٠ جرام بس.',
    descEn: 'Running shoe with a flexible EVA sole and side ventilation. 240g, built for long walks.',
    rating: 4.7, reviews: 96, stock: 31, sizes: _shoeSizes,
    colors: [['#1F1D24', 'أسود', 'Black'], ['#6B7280', 'رمادي', 'Grey']], daysAgo: 5,
  ),
  SeedProduct(
    id: 'p03', slug: 'sandals', cat: 'shoes',
    nameAr: 'صندل جلد طبيعي', nameEn: 'Leather Sandals', brand: 'جلد القاهرة',
    price: 1290,
    descAr: 'صندل جلد طبيعي مخيط يدويًا من ورشة في الجمالية، النعل جلد مبطن وبيطري مع الوقت.',
    descEn: 'Hand-stitched natural leather sandals from a Cairo workshop, with a padded leather sole.',
    rating: 4.4, reviews: 54, stock: 18, sizes: ['39', '40', '41', '42', '43', '44'],
    colors: [['#7B4B2A', 'بني', 'Brown'], ['#2B2520', 'أسود', 'Black']], daysAgo: 11,
  ),
  SeedProduct(
    id: 'p04', slug: 'boots', cat: 'shoes',
    nameAr: 'بوت شامواه بكعب', nameEn: 'Suede Ankle Boots', brand: 'NORD',
    price: 2950, oldPrice: 3600,
    descAr: 'بوت شامواه بكعب ٥ سم وسحاب على الجنب، بطانة قطنية دافية للشتا.',
    descEn: 'Suede ankle boots with a 5cm heel, side zip and warm cotton lining.',
    badgeAr: 'جديد', badgeEn: 'New',
    rating: 4.8, reviews: 41, stock: 12, sizes: ['38', '39', '40', '41', '42', '43', '44'],
    colors: [['#C7B49A', 'بيج', 'Beige'], ['#6E5842', 'بني فاتح', 'Tan']], daysAgo: 1,
  ),
  SeedProduct(
    id: 'p05', slug: 'bag-shoulder', cat: 'bags',
    nameAr: 'شنطة كتف جلد طبيعي', nameEn: 'Leather Shoulder Bag', brand: 'Atelier 27',
    price: 2150,
    descAr: 'شنطة كتف جلد طبيعي بحجم يكفي الموبايل والمحفظة، جيب داخلي بسحاب وحزام قابل للتعديل.',
    descEn: 'Natural leather shoulder bag, sized for a phone and wallet, with an inner zip pocket.',
    rating: 4.7, reviews: 87, stock: 24,
    colors: [['#1E1B22', 'أسود', 'Black'], ['#8B3A2F', 'أحمر غامق', 'Burgundy']], daysAgo: 4,
  ),
  SeedProduct(
    id: 'p06', slug: 'backpack', cat: 'bags',
    nameAr: 'شنطة ظهر لابتوب ١٥ بوصة', nameEn: '15" Laptop Backpack', brand: 'MADAR Work',
    price: 1750, oldPrice: 2100,
    descAr: 'شنطة ظهر بجيب مبطن للابتوب لحد ١٥ بوصة، قماش مقاوم للماء وظهر مبطن مريح.',
    descEn: 'Padded 15" laptop sleeve, water-resistant shell and a breathable back panel.',
    badgeAr: 'الأكثر مبيعًا', badgeEn: 'Best seller',
    rating: 4.5, reviews: 143, stock: 56,
    colors: [['#2C3038', 'كحلي غامق', 'Navy'], ['#3F3B36', 'رمادي', 'Grey']], daysAgo: 8,
  ),
  SeedProduct(
    id: 'p07', slug: 'wallet', cat: 'bags',
    nameAr: 'محفظة جلد صغيرة', nameEn: 'Compact Leather Wallet', brand: 'جلد القاهرة',
    price: 690,
    descAr: 'محفظة جلد طبيعي بست جيوب كروت وجيب للفكة، سمكها ١ سم بس.',
    descEn: 'Compact natural leather wallet with six card slots and a coin pocket, 1cm thick.',
    rating: 4.3, reviews: 62, stock: 40,
    colors: [['#5A3A22', 'بني', 'Brown'], ['#211E1B', 'أسود', 'Black']], daysAgo: 15,
  ),
  SeedProduct(
    id: 'p08', slug: 'duffel', cat: 'bags',
    nameAr: 'شنطة سفر رياضية ٤٠ لتر', nameEn: '40L Travel Duffel', brand: 'STRIKE',
    price: 1480,
    descAr: 'شنطة سفر ٤٠ لتر بجيب منفصل للأحذية وحزام كتف قابل للفك، تنفع جيم وأسبوع سفر.',
    descEn: '40L duffel with a separate shoe compartment and a detachable shoulder strap.',
    rating: 4.6, reviews: 38, stock: 22,
    colors: [['#8E2F2F', 'أحمر', 'Red'], ['#24262B', 'أسود', 'Black']], daysAgo: 6,
  ),
  SeedProduct(
    id: 'p09', slug: 'tshirt', cat: 'clothing',
    nameAr: 'تيشيرت قطن مصري ١٠٠٪', nameEn: '100% Egyptian Cotton Tee', brand: 'MADAR Basics',
    price: 349, oldPrice: 450,
    descAr: 'تيشيرت قطن مصري ١٠٠٪، ١٨٠ جرام، قصة مستقيمة ورقبة مضلعة مش بتبوظ مع الغسيل.',
    descEn: '180gsm Egyptian cotton tee with a straight cut and a ribbed collar that keeps its shape.',
    badgeAr: 'خصم', badgeEn: 'Sale',
    rating: 4.6, reviews: 312, stock: 120, sizes: _clothSizes,
    colors: [['#FBF8F2', 'أوف وايت', 'Off-white'], ['#2B2A2E', 'أسود', 'Black'], ['#7C6A55', 'بيج', 'Sand']], daysAgo: 3,
  ),
  SeedProduct(
    id: 'p10', slug: 'hoodie', cat: 'clothing',
    nameAr: 'هودي قطن ثقيل', nameEn: 'Heavy Cotton Hoodie', brand: 'MADAR Basics',
    price: 899, oldPrice: 1150,
    descAr: 'هودي ٤٠٠ جرام قطن مبطن من جوه، كابوشة مزدوجة وجيب كنغر. دافي من غير ما يبقى تقيل.',
    descEn: '400gsm brushed cotton hoodie with a double hood and kangaroo pocket.',
    rating: 4.7, reviews: 205, stock: 74, sizes: _clothSizes,
    colors: [['#9A9A9C', 'رمادي', 'Grey'], ['#25282D', 'أسود', 'Black'], ['#4B5A6B', 'أزرق', 'Blue']], daysAgo: 7,
  ),
  SeedProduct(
    id: 'p11', slug: 'shirt', cat: 'clothing',
    nameAr: 'قميص كتان صيفي', nameEn: 'Linen Summer Shirt', brand: 'NORD',
    price: 1050,
    descAr: 'قميص كتان ٥٥٪ مخلوط بقطن، قصة واسعة شوية وبيتهوي في الحر. الأكمام تنزل تحت الكوع.',
    descEn: '55% linen summer shirt with a relaxed cut and sleeves that fall below the elbow.',
    rating: 4.4, reviews: 74, stock: 33, sizes: ['S', 'M', 'L', 'XL'],
    colors: [['#E4DCCB', 'بيج', 'Beige'], ['#8FA3A8', 'أزرق باهت', 'Dusty blue']], daysAgo: 9,
  ),
  SeedProduct(
    id: 'p12', slug: 'jeans', cat: 'clothing',
    nameAr: 'جينز واسع غسيل فاتح', nameEn: 'Relaxed Light Wash Jeans', brand: 'STRIKE',
    price: 1290, oldPrice: 1600,
    descAr: 'جينز دنيم ١٢ أونصة بقصة واسعة من فوق وضيقة شوية من تحت، غسيل فاتح.',
    descEn: '12oz denim, relaxed through the thigh with a tapered leg, light wash.',
    rating: 4.5, reviews: 158, stock: 48, sizes: _jeansSizes,
    colors: [['#9FB6CC', 'أزرق فاتح', 'Light blue'], ['#3B4A5C', 'أزرق غامق', 'Indigo']], daysAgo: 10,
  ),
  SeedProduct(
    id: 'p13', slug: 'abaya', cat: 'clothing',
    nameAr: 'عباية كريب سادة', nameEn: 'Plain Crepe Abaya', brand: 'Atelier 27',
    price: 1650,
    descAr: 'عباية كريب مبطنة خفيفة بقصة واسعة وأكمام طويلة، مفيش تطريز — سادة ونضيفة.',
    descEn: 'Lightly lined crepe abaya with a loose cut and long sleeves. Plain, no embroidery.',
    rating: 4.8, reviews: 91, stock: 27, sizes: ['S', 'M', 'L', 'XL'],
    colors: [['#1B1A1F', 'أسود', 'Black'], ['#3A3346', 'كحلي', 'Navy']], daysAgo: 2,
  ),
  SeedProduct(
    id: 'p14', slug: 'headphones', cat: 'tech',
    nameAr: 'هيدفون بلوتوث عازل للضوضاء', nameEn: 'Noise-Cancelling Headphones', brand: 'VOLTA',
    price: 3450, oldPrice: 4200,
    descAr: 'هيدفون فوق الأذن بعزل ضوضاء نشط، بطارية ٤٠ ساعة وبلوتوث ٥.٣. بيتنطبق مع الحالات الصامتة.',
    descEn: 'Over-ear ANC headphones, 40h battery, Bluetooth 5.3 and multipoint pairing.',
    badgeAr: 'الأكثر مبيعًا', badgeEn: 'Best seller',
    rating: 4.7, reviews: 267, stock: 19,
    colors: [['#EDEAE3', 'أوف وايت', 'Off-white'], ['#1A1A1D', 'أسود', 'Black']], daysAgo: 1,
  ),
  SeedProduct(
    id: 'p15', slug: 'earbuds', cat: 'tech',
    nameAr: 'إيربودز لاسلكية بعلبة شحن', nameEn: 'Wireless Earbuds', brand: 'VOLTA',
    price: 1890, oldPrice: 2400,
    descAr: 'إيربودز بميكروفونين للعزل، ٦ ساعات في الأذن و٢٤ ساعة مع العلبة، ومقاومة للعرق IPX4.',
    descEn: 'Dual-mic earbuds, 6h in the ear and 24h with the case, IPX4 sweat resistance.',
    rating: 4.5, reviews: 431, stock: 65,
    colors: [['#F5F3EE', 'أبيض', 'White'], ['#2B2B30', 'أسود', 'Black']], daysAgo: 4,
  ),
  SeedProduct(
    id: 'p16', slug: 'smartwatch', cat: 'tech',
    nameAr: 'ساعة ذكية شاشة أموليد', nameEn: 'AMOLED Smartwatch', brand: 'VOLTA',
    price: 3900,
    descAr: 'ساعة بشاشة أموليد ١.٤٣ بوصة، قياس نبض وأكسجين ونوم، وبطارية ١٠ أيام في الاستخدام العادي.',
    descEn: '1.43" AMOLED smartwatch with heart rate, SpO2, sleep tracking and 10-day battery.',
    badgeAr: 'جديد', badgeEn: 'New',
    rating: 4.6, reviews: 189, stock: 21,
    colors: [['#D9D6CF', 'فضي', 'Silver'], ['#23262B', 'أسود', 'Black']], daysAgo: 0,
  ),
  SeedProduct(
    id: 'p17', slug: 'speaker', cat: 'tech',
    nameAr: 'سبيكر بلوتوث مقاوم للماء', nameEn: 'Waterproof Bluetooth Speaker', brand: 'VOLTA',
    price: 2250, oldPrice: 2800,
    descAr: 'سبيكر ٢٠ وات بصوت عالي ونقي، مقاوم للماء IPX7 وبطارية ١٢ ساعة.',
    descEn: '20W speaker with a clean, loud output, IPX7 waterproofing and 12h battery.',
    rating: 4.4, reviews: 122, stock: 30,
    colors: [['#2A2D33', 'أسود', 'Black'], ['#B9603F', 'نحاسي', 'Copper']], daysAgo: 12,
  ),
  SeedProduct(
    id: 'p18', slug: 'powerbank', cat: 'tech',
    nameAr: 'باور بانك ٢٠٠٠٠ مللي أمبير', nameEn: '20,000mAh Power Bank', brand: 'VOLTA',
    price: 1150,
    descAr: 'باور بانك ٢٠٠٠٠ مللي أمبير بشحن سريع ٢٢.٥ وات ومنفذين USB-C وUSB-A، وشاشة نسبة.',
    descEn: '20,000mAh power bank with 22.5W fast charging, USB-C and USB-A, plus a percentage display.',
    rating: 4.5, reviews: 340, stock: 88,
    colors: [['#26282C', 'أسود', 'Black']], daysAgo: 13,
  ),
  SeedProduct(
    id: 'p19', slug: 'perfume', cat: 'beauty',
    nameAr: 'عطر شرقي — عود وفانيلا ١٠٠ مل', nameEn: 'Oud & Vanilla Eau de Parfum', brand: 'MAISON NIL',
    price: 2650, oldPrice: 3100,
    descAr: 'عطر شرقي دافي: عود ولبان في الأول، فانيلا وعنبر في الآخر. ثباته ٨-١٠ ساعات.',
    descEn: 'Warm oriental: oud and frankincense opening into vanilla and amber. 8-10h longevity.',
    badgeAr: 'الأكثر مبيعًا', badgeEn: 'Best seller',
    rating: 4.8, reviews: 156, stock: 26,
    colors: [['#8A6A3F', 'ذهبي', 'Gold']], daysAgo: 3,
  ),
  SeedProduct(
    id: 'p20', slug: 'serum', cat: 'beauty',
    nameAr: 'سيروم فيتامين سي ٣٠ مل', nameEn: 'Vitamin C Serum 30ml', brand: 'MAISON NIL',
    price: 780,
    descAr: 'سيروم فيتامين سي ١٠٪ مع حمض الهيالورونيك، للاستخدام الصبح قبل الشمس.',
    descEn: '10% vitamin C serum with hyaluronic acid, for morning use under sunscreen.',
    rating: 4.5, reviews: 233, stock: 54,
    colors: [['#E9B24C', 'برتقالي', 'Amber']], daysAgo: 6,
  ),
  SeedProduct(
    id: 'p21', slug: 'cream', cat: 'beauty',
    nameAr: 'كريم مرطب بحمض الهيالورونيك', nameEn: 'Hyaluronic Moisturiser', brand: 'MAISON NIL',
    price: 620, oldPrice: 750,
    descAr: 'كريم مرطب خفيف بحمض الهيالورونيك والسيراميد، بيتشرب في الجلد من غير لزوجة.',
    descEn: 'Light moisturiser with hyaluronic acid and ceramides. Absorbs without stickiness.',
    rating: 4.6, reviews: 178, stock: 47,
    colors: [['#F1EDE6', 'أبيض', 'White']], daysAgo: 8,
  ),
  SeedProduct(
    id: 'p22', slug: 'coffee', cat: 'home',
    nameAr: 'ماكينة قهوة إسبريسو', nameEn: 'Espresso Coffee Maker', brand: 'BAYT',
    price: 6900, oldPrice: 8200,
    descAr: 'ماكينة إسبريسو ٢٠ بار بمبخر حليب وحامل فلتر مزدوج، بتشتغل على ١٤٠٠ وات.',
    descEn: '20-bar espresso machine with a steam wand, dual filter holder and 1400W element.',
    badgeAr: 'خصم', badgeEn: 'Sale',
    rating: 4.7, reviews: 64, stock: 9,
    colors: [['#B8B5AF', 'ستانلس', 'Steel'], ['#24262A', 'أسود', 'Black']], daysAgo: 5,
  ),
  SeedProduct(
    id: 'p23', slug: 'mugs', cat: 'home',
    nameAr: 'طقم كوبين سيراميك', nameEn: 'Set of 2 Ceramic Mugs', brand: 'BAYT',
    price: 450,
    descAr: 'كوبين سيراميك ٣٥٠ مل بطلاء مطفي، آمنين في غسالة الأطباق والميكروويف.',
    descEn: 'Two 350ml ceramic mugs with a matte glaze, dishwasher and microwave safe.',
    rating: 4.5, reviews: 118, stock: 62,
    colors: [['#F3F1EC', 'أبيض', 'White']], daysAgo: 10,
  ),
  SeedProduct(
    id: 'p24', slug: 'lamp', cat: 'home',
    nameAr: 'أباجورة خشب وكتان', nameEn: 'Wood & Linen Table Lamp', brand: 'BAYT',
    price: 1350, oldPrice: 1700,
    descAr: 'أباجورة قاعدة خشب زان وغطا كتان، ضوء دافي ٢٧٠٠ كلفن ولمبة LED ٩ وات جوه العلبة.',
    descEn: 'Beech base with a linen shade, 2700K warm light, 9W LED bulb included.',
    rating: 4.6, reviews: 47, stock: 15,
    colors: [['#D8C3A5', 'خشبي', 'Wood'], ['#EFE7DA', 'بيج', 'Beige']], daysAgo: 7,
  ),
  SeedProduct(
    id: 'p25', slug: 'candle', cat: 'home',
    nameAr: 'شمعة معطرة — عنبر وليمون', nameEn: 'Amber & Lemon Candle', brand: 'BAYT',
    price: 390,
    descAr: 'شمعة صويا ٢٠٠ جرام برايحة عنبر وليمون، مدة الحرق ٣٥ ساعة.',
    descEn: '200g soy candle, amber and lemon, around 35 hours of burn time.',
    rating: 4.4, reviews: 203, stock: 74,
    colors: [['#E3D6BE', 'كريمي', 'Cream']], daysAgo: 11,
  ),
  SeedProduct(
    id: 'p26', slug: 'blanket', cat: 'home',
    nameAr: 'بطانية قطن مطرزة', nameEn: 'Embroidered Cotton Blanket', brand: 'BAYT',
    price: 1850, oldPrice: 2200,
    descAr: 'بطانية قطن ٢٢٠×٢٤٠ سم بغرزة مطرزة على الحرف، دافية وخفيفة.',
    descEn: '220x240cm cotton blanket with an embroidered edge. Warm but light.',
    rating: 4.7, reviews: 89, stock: 23,
    colors: [['#C9C2B4', 'رمادي دافي', 'Warm grey'], ['#8E7C63', 'بني', 'Taupe']], daysAgo: 4,
  ),
  SeedProduct(
    id: 'p27', slug: 'plates', cat: 'home',
    nameAr: 'طقم أطباق سيراميك ٦ قطع', nameEn: '6-Piece Ceramic Dinner Set', brand: 'BAYT',
    price: 1250,
    descAr: 'ست أطباق عشاء سيراميك ٢٦ سم بطلاء رياكتيف، كل طبق شكله مختلف شوية — وده المقصود.',
    descEn: 'Six 26cm reactive-glaze dinner plates, each with a slightly different finish.',
    rating: 4.3, reviews: 52, stock: 17,
    colors: [['#8FA2A0', 'أخضر باهت', 'Sage'], ['#EDE7DC', 'عاجي', 'Ivory']], daysAgo: 14,
  ),
];
