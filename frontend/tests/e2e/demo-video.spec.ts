import { test, expect } from '@playwright/test';
import {
  adminEmail,
  adminPassword,
  customerEmail,
  customerPassword,
  DEMO_VIEWPORT,
  signIn,
  stabilize
} from './demo-helpers';

test.use({
  viewport: DEMO_VIEWPORT,
  video: 'on'
});

test.describe('Live demo video capture', () => {
  test.beforeEach(() => {
    test.skip(
      process.env.CAPTURE_DEMO_VIDEO !== '1',
      'Set CAPTURE_DEMO_VIDEO=1 with live backend and npm run dev:live running'
    );
  });

  test('record functional full-stack demo flow', async ({ page }) => {
    await page.goto('/products');
    await stabilize(page, page.getByRole('heading', { name: 'Products' }));
    await expect(page.getByRole('link', { name: 'Wireless Mouse' }).first()).toBeVisible({
      timeout: 15_000
    });

    await signIn(page, customerEmail, customerPassword);

    await page.getByRole('link', { name: 'Wireless Mouse' }).first().click();
    await stabilize(page, page.getByRole('heading', { name: 'Wireless Mouse' }));
    await page.getByRole('button', { name: 'Add to cart' }).click();
    await stabilize(page, page.getByText('Added to cart'));

    await page.goto('/cart');
    await stabilize(page, page.getByRole('heading', { name: 'Shopping cart' }));

    await page.goto('/checkout');
    await stabilize(page, page.getByRole('heading', { name: 'Confirm your order' }));

    await page.goto('/orders');
    await stabilize(page, page.getByRole('heading', { name: 'Your orders' }));

    await page.getByRole('button', { name: 'Sign out' }).click();
    await signIn(page, adminEmail, adminPassword);

    await page.goto('/admin/products');
    await stabilize(page, page.getByRole('heading', { name: 'Manage products' }));
    await expect(page.getByRole('button', { name: 'Create product' })).toBeVisible();
  });
});
