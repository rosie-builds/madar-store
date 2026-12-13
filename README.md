# مَدار · MADAR

A mobile store app built in Flutter. Arabic RTL first, English on a switch, and a real
local SQLite database behind it, so the catalogue, cart and orders keep working with no
network at all.

The identity is its own: deep plum ink, warm sand paper, coral for prices and actions,
and El Messiri headings over Almarai body text. Nothing here is borrowed from the other
store apps in the family.

## Screenshots

Every screenshot below is a real capture of the running app, not a mockup.

| Browse | Product | Cart | Checkout |
| --- | --- | --- | --- |
| [![Home](docs/screenshots/01-home.png)](docs/screenshots/01-home.png) | [![Product](docs/screenshots/02-product.png)](docs/screenshots/02-product.png) | [![Cart](docs/screenshots/03-cart.png)](docs/screenshots/03-cart.png) | [![Checkout](docs/screenshots/04-checkout.png)](docs/screenshots/04-checkout.png) |

| Order placed | Tracking | My orders | Categories |
| --- | --- | --- | --- |
| [![Order placed](docs/screenshots/05-order-placed.png)](docs/screenshots/05-order-placed.png) | [![Tracking](docs/screenshots/06-tracking.png)](docs/screenshots/06-tracking.png) | [![Orders](docs/screenshots/07-orders.png)](docs/screenshots/07-orders.png) | [![Categories](docs/screenshots/08-categories.png)](docs/screenshots/08-categories.png) |

| Search | Search results | Filters | Saved |
| --- | --- | --- | --- |
| [![Search](docs/screenshots/09-search.png)](docs/screenshots/09-search.png) | [![Results](docs/screenshots/10-search-results.png)](docs/screenshots/10-search-results.png) | [![Filters](docs/screenshots/11-filters.png)](docs/screenshots/11-filters.png) | [![Saved](docs/screenshots/12-favorites.png)](docs/screenshots/12-favorites.png) |

| English switch | Orders in English |
| --- | --- |
| [![Language](docs/screenshots/13-english.png)](docs/screenshots/13-english.png) | [![English orders](docs/screenshots/14-english-orders.png)](docs/screenshots/14-english-orders.png) |

## What is in it

**Browse.** Home with a featured rail, the six categories, and a product grid. Category
screens carry sort chips (newest, price up, price down, top rated) and filter sheets
(brand, size, colour, price range, discounted only). Search matches name, brand, tags and
category in Arabic and English, and remembers recent searches.

**Product.** Photo, gallery, price with the old price struck through, rating, size and
colour variants read from the database, description, and stock state. Sizes that are sold
out are shown as sold out, not hidden.

**Cart and checkout.** Cart lines with quantity steppers, per-line and order totals,
shipping and free-shipping threshold, then checkout with the saved address pre-filled from
the database, cash on delivery or card, and an order placed against a real row.

**Orders.** Order list with status chips and a progress bar, order detail with the item
lines, the address, the totals, and a tracking timeline built from order events. Two past
orders are seeded so the list and the timeline have something real to show.

**Saved and account.** Favourites with an empty state, account screen with counters,
saved addresses, and settings where the language switch lives.

## Design language

| Token | Value | Used for |
| --- | --- | --- |
| Ink | `#2A1B3D` plum | headings, primary text |
| Plum | `#5B3A73` | identity blocks, selected states |
| Coral | `#F4715B` | prices, primary actions |
| Sand | `#F6EFE6` paper | app background |
| Surface | `#FFFFFF` | cards |
| Line | `#E7DDD1` | hairlines and dividers |

Cards use a 20 px radius, a hairline border and no heavy shadow. Type is El Messiri for
display and Almarai for body, both bundled in `assets/fonts`, so nothing depends on a
system font. Prices are EGP with Western digits (`1,890 EGP`), phone numbers and order
codes are forced LTR inside RTL text, and dates are written in Arabic month names when the
app is in Arabic.

## Architecture

```
lib/
  core/          colours, money and date formatting, the L10n string table
  theme/         fonts, text scale, Material 3 theme built from the tokens
  data/
    models.dart          Category, Product, Variant, CartLine, Order, OrderEvent, Address
    seed_catalogue.dart  the seeded Egyptian catalogue
    db/                  schema, seeding, web and io database factories
    repositories.dart    CatalogRepository, CartRepository, FavoriteRepository,
                         OrderRepository, AccountRepository
  state/         StoreState, one ChangeNotifier behind an InheritedNotifier
  ui/            one file per screen plus shared widgets
```

Screens never touch SQL. They call repositories, repositories own the SQL, and the only
thing the UI knows is the model classes. A backend can be dropped in behind the same
repository interfaces without touching a screen.

Everything is offline. The database opens before the first frame is drawn, behind a splash
screen, and a failure there shows an error screen instead of a blank app.

### Data model

`categories`, `products`, `variants`, `cart_items`, `favorites`, `orders`, `order_items`,
`order_events`, `addresses`, `settings`.

Products carry Arabic and English names, brand, price, old price, rating, stock, tags and
a photo. Variants are size and colour rows per product. Orders carry a code
(`MDR-####`), status, address snapshot, subtotal, shipping, discount and total, and their
timeline lives in `order_events`. The seed ships 6 categories and 27 products with prices
in EGP, plus two past orders so the orders screens are never empty on first run.

## Run it

```bash
flutter pub get
flutter run                     # device or emulator
flutter run -d chrome           # web, useful for quick visual checks
```

The app targets Android, but the data layer is shared, so the web build runs the same
screens against a browser SQLite build.

## Test it

```bash
flutter analyze
flutter test
```

`test/store_test.dart` covers the repository layer against an in-memory database: seed
counts, cart add and quantity merge, cart totals, checkout writing an order and its items,
favourites, search, and filters. 8 tests, all passing.

## Build the APK

```bash
flutter build apk --release --target-platform android-arm64
```

The local build is signed with the release key described in `android/key.properties`
(not in this repository). The verified local artifact was 24,072,275 bytes, package
`com.madar.madar`, minSdk 24, targetSdk 36, arm64 only.

## GitHub Actions

`.github/workflows/android.yml` builds a signed arm64 release APK and attaches it to a
release when a `v*` tag is pushed. Running it by hand keeps the APK as a workflow artifact.

To sign with the same key as the local build, set four repository secrets:
`ANDROID_KEYSTORE_BASE64` (the keystore, base64 encoded), `ANDROID_STORE_PASSWORD`,
`ANDROID_KEY_ALIAS` and `ANDROID_KEY_PASSWORD`. With no secrets set, the workflow
generates a throwaway key so the build still produces an installable APK.

**This workflow has not been run.** It was written on a machine without the repository
remote, so it is untested until the first push runs it.

## Photos

Product photos are from Pexels, used under the Pexels free licence, and cropped to 4:5.
They are placeholders for a real catalogue and should be replaced with the store's own
photography before launch.
