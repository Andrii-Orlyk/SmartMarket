import { test, expect } from '@playwright/test';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const screenshotDir = path.resolve(__dirname, '../../../docs/assets/screenshots');

const customerEmail = 'customer@smartmarket.dev';
const customerPassword = 'Password123!';
const adminEmail = 'admin@smartmarket.dev';
const adminPassword = 'Password123!';

async function signIn(page: import('@playwright/test').Page, email: string, password: string) {
  await page.goto('/login');
  await page.getByLabel('Email').fill(email);
  await page.getByLabel('Password').fill(password);
  await page.getByRole('button', { name: 'Sign in', exact: true }).click();
  await expect(page.getByRole('button', { name: 'Sign out' })).toBeVisible({ timeout: 15_000 });
}

test.describe('Live demo evidence capture', () => {
  test.beforeEach(() => {
    test.skip(
      process.env.CAPTURE_DEMO_EVIDENCE !== '1',
      'Set CAPTURE_DEMO_EVIDENCE=1 with live backend and npm run dev:live running'
    );
  });

  test('capture live full-stack screenshots', async ({ page, browser }) => {
    await page.goto('/products');
    await expect(page.getByRole('heading', { name: 'Products' })).toBeVisible();
    await expect(page.getByText('SmartBook 14 Laptop')).toBeVisible({ timeout: 15_000 });
    await page.screenshot({ path: path.join(screenshotDir, '01-catalog-live.png'), fullPage: true });

    await page.getByRole('link', { name: 'SmartBook 14 Laptop' }).first().click();
    await expect(page.getByRole('heading', { name: 'SmartBook 14 Laptop' })).toBeVisible();
    await page.screenshot({ path: path.join(screenshotDir, '02-product-details-live.png'), fullPage: true });

    await signIn(page, customerEmail, customerPassword);

    await page.goto('/cart');
    await expect(page.getByRole('heading', { name: 'Shopping cart' })).toBeVisible();
    await expect(page.getByRole('heading', { name: 'Wireless Headset Pro' })).toBeVisible({
      timeout: 15_000
    });
    await page.screenshot({ path: path.join(screenshotDir, '03-cart-live.png'), fullPage: true });

    await page.goto('/checkout');
    await expect(page.getByRole('heading', { name: 'Confirm your order' })).toBeVisible();
    await page.screenshot({ path: path.join(screenshotDir, '04-checkout-live.png'), fullPage: true });

    await page.goto('/orders');
    await expect(page.getByRole('heading', { name: 'Your orders' })).toBeVisible();
    await expect(page.getByRole('link', { name: 'SM-DEMO-1001' })).toBeVisible({ timeout: 15_000 });
    await page.screenshot({ path: path.join(screenshotDir, '05-orders-live.png'), fullPage: true });

    await page.getByRole('button', { name: 'Sign out' }).click();
    await signIn(page, adminEmail, adminPassword);

    await page.goto('/admin/products');
    await expect(page.getByRole('heading', { name: 'Manage products' })).toBeVisible();
    await page.screenshot({ path: path.join(screenshotDir, '06-admin-products-live.png'), fullPage: true });

    const swaggerPage = await browser.newPage();
    await swaggerPage.goto('http://localhost:5000/swagger/index.html');
    await expect(swaggerPage).toHaveTitle(/Swagger UI/i, { timeout: 15_000 });
    await swaggerPage.screenshot({ path: path.join(screenshotDir, '07-swagger-api.png'), fullPage: true });
    await swaggerPage.close();
  });
});
