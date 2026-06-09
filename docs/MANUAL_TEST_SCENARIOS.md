# Manual Test Scenarios

Use these scenarios during live API mode unless noted otherwise.

## Auth

### Register

1. Open `/register`
2. Submit valid user details
3. Expect successful sign-in and redirect to catalog/home

### Login

1. Open `/login`
2. Sign in with a valid account
3. Expect authenticated navigation state

Backend seed admin:

- `admin@smartmarket.dev` / `Password123!`

## Catalog

### Browse products

1. Open `/products`
2. Expect product cards from API data
3. Apply search or price filters if available

### Product details

1. Open a product details page
2. Expect name, price, stock, and description
3. Confirm inactive/out-of-stock messaging when applicable

## Cart

### Add to cart

1. Sign in
2. Add a product from details page
3. Open `/cart`
4. Expect line item and totals

### Update quantity

1. Change quantity in cart
2. Expect updated line total and cart total

### Remove item

1. Remove a cart line
2. Expect item disappearance and recalculated total

## Checkout

### Create order

1. With items in cart, open `/checkout`
2. Submit checkout
3. Expect order confirmation and redirect to order details or orders list

## Orders

### Order history

1. Open `/orders`
2. Expect previously created orders

### Order details

1. Open an order details page
2. Expect order number, status, items, and totals

## Admin products

Admin product listing uses public `GET /api/products`. Protected admin endpoints handle create, update, deactivate, and remove. `GET /api/admin/products` is not used for listing and may return 405 by design.

### Create product

1. Sign in as admin
2. Open `/admin/products`
3. Create a new product
4. Expect it in admin list and public catalog if active

### Edit product

1. Update name, price, stock, or description
2. Expect persisted changes

### Deactivate product

1. Deactivate or delete a product
2. Expect it removed from public catalog or marked inactive

## Conflict scenarios

### Product unavailable / insufficient stock

1. Add product to cart
2. Reduce stock through admin or attempt over-quantity checkout
3. Expect business conflict messaging (409-style behavior)

### Unauthorized route

1. Sign out or use non-admin account
2. Open admin route
3. Expect blocked access / redirect

## Demo mode equivalents

Most UI flows can also be exercised in MSW demo mode, but those results do not validate backend behavior.
