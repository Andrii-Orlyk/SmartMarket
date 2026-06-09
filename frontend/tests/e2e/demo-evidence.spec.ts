import { test, expect } from '@playwright/test';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import {
  adminEmail,
  adminPassword,
  captureScreenshot,
  customerEmail,
  customerPassword,
  DEMO_VIEWPORT,
  signIn,
  stabilize
} from './demo-helpers';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const screenshotDir = path.resolve(__dirname, '../../../docs/assets/screenshots');

test.describe('Live demo evidence capture', () => {
  test.use({ viewport: DEMO_VIEWPORT });

  test.beforeEach(() => {
    test.skip(
      process.env.CAPTURE_DEMO_EVIDENCE !== '1',
      'Set CAPTURE_DEMO_EVIDENCE=1 with live backend and npm run dev:live running'
    );
  });

  test('capture live full-stack screenshots', async ({ page, browser }) => {
    await page.goto('/products');
    await captureScreenshot(
      page,
      path.join(screenshotDir, '01-catalog-live.png'),
      page.getByRole('heading', { name: 'Products' })
    );
    await expect(page.getByText('SmartBook 14 Laptop')).toBeVisible({ timeout: 15_000 });

    await page.getByRole('link', { name: 'SmartBook 14 Laptop' }).first().click();
    await captureScreenshot(
      page,
      path.join(screenshotDir, '02-product-details-live.png'),
      page.getByRole('heading', { name: 'SmartBook 14 Laptop' })
    );

    await signIn(page, customerEmail, customerPassword);

    await page.goto('/cart');
    await captureScreenshot(
      page,
      path.join(screenshotDir, '03-cart-live.png'),
      page.getByRole('heading', { name: 'Shopping cart' })
    );
    await expect(page.getByRole('heading', { name: 'Wireless Headset Pro' })).toBeVisible({
      timeout: 15_000
    });

    await page.goto('/checkout');
    await captureScreenshot(
      page,
      path.join(screenshotDir, '04-checkout-live.png'),
      page.getByRole('heading', { name: 'Confirm your order' })
    );

    await page.goto('/orders');
    await captureScreenshot(
      page,
      path.join(screenshotDir, '05-orders-live.png'),
      page.getByRole('heading', { name: 'Your orders' })
    );
    await expect(page.getByRole('link', { name: 'SM-DEMO-1001' })).toBeVisible({ timeout: 15_000 });

    await page.getByRole('button', { name: 'Sign out' }).click();
    await signIn(page, adminEmail, adminPassword);

    await page.goto('/admin/products');
    await captureScreenshot(
      page,
      path.join(screenshotDir, '06-admin-products-live.png'),
      page.getByRole('heading', { name: 'Manage products' })
    );

    const swaggerPage = await browser.newPage({ viewport: DEMO_VIEWPORT });
    await swaggerPage.goto('http://localhost:5000/swagger/index.html');
    await expect(swaggerPage).toHaveTitle(/Swagger UI/i, { timeout: 15_000 });
    await stabilize(swaggerPage);
    await swaggerPage.screenshot({
      path: path.join(screenshotDir, '07-swagger-api.png'),
      fullPage: true
    });
    await swaggerPage.close();
  });
});
