# E-commerce App UI

A Flutter shopping-interface project featuring a local product catalogue, product details, favourites, a shopping cart, and a basic checkout flow.

**Author:** Abdullahi Ahmad Bose

## Screenshots

The screenshots below show the app's main shopping and profile interfaces.

| Home / Product Catalogue | Product Details |
| --- | --- |
| ![Home screen](screenshots/01-home.png) | ![Product details screen](screenshots/02-product-details.png) |

| Shopping Cart | Profile |
| --- | --- |
| ![Shopping cart screen](screenshots/03-cart.png) | ![Profile screen](screenshots/04-profile.png) |

## Features

- Browse a locally defined product catalogue with product images.
- Search products by title.
- Filter products by Electronics, Fashion, Shoes, and Watches.
- Open a product details page with its image, price, and description.
- Add products to the cart and increase or decrease item quantities.
- Remove cart items and calculate the cart total.
- Add and remove favourites.
- Navigate between Home, Favorites, Cart, and Profile sections.
- Enter name, phone number, and delivery address in the checkout form.

## Checkout scope

The checkout screen validates that the three form fields are filled, displays an order-success dialog, and clears the in-memory cart. It is a UI demonstration only: there is no payment gateway, order API, server-side order creation, or persistent customer/order storage.

## Tech stack

- Flutter and Dart
- Riverpod for cart and favourites state
- Material widgets
- Bundled product images in `assets/images/`

## Run locally

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Clone the repository and open the project root.
3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run on an emulator or connected device:

   ```bash
   flutter run
   ```

## Project structure

- `lib/data/products.dart` — local product catalogue.
- `lib/models/` — product and cart-item models.
- `lib/providers/cart_provider.dart` — cart operations and derived item-count/total providers.
- `lib/providers/favorites_provider.dart` — favourites state.
- `lib/screens/` — home, product details, cart, checkout, favourites, profile, and navigation screens.
- `lib/theme/app_theme.dart` — application theme.
- `assets/images/` — product images referenced by the catalogue.

## Project status

This project demonstrates Flutter UI composition, navigation, local assets, and Riverpod state management. Cart and favourites state are in memory and reset when the app process restarts; backend integration and real checkout are not implemented.

## Licensing and image assets

The original project source code is licensed under the MIT License; see
[LICENSE](LICENSE). The product photographs and other image files in
`assets/images/` are excluded from that code licence. They are included with
permission from their respective rights holders, and remain subject to those
owners' terms. The MIT licence does not grant permission to reuse, redistribute,
or modify those images. Contact the relevant rights holder for separate
permission before reusing them.
