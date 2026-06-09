import { expect, type Locator, type Page } from '@playwright/test';

export const DEMO_VIEWPORT = { width: 1440, height: 1000 };

export const customerEmail = 'customer@smartmarket.dev';
export const customerPassword = 'Password123!';
export const adminEmail = 'admin@smartmarket.dev';
export const adminPassword = 'Password123!';

export async function stabilize(page: Page, expectedLocator?: Locator) {
  if (expectedLocator) {
    await expect(expectedLocator).toBeVisible({ timeout: 15_000 });
  }

  await page.waitForLoadState('domcontentloaded');
  await page.waitForLoadState('networkidle').catch(() => {});
  await page.waitForTimeout(1_500);
}

export async function signIn(page: Page, email: string, password: string) {
  await page.goto('/login');
  await page.getByLabel('Email').fill(email);
  await page.getByLabel('Password').fill(password);
  await page.getByRole('button', { name: 'Sign in', exact: true }).click();
  await expect(page.getByRole('button', { name: 'Sign out' })).toBeVisible({ timeout: 15_000 });
  await stabilize(page, page.getByRole('button', { name: 'Sign out' }));
}

export async function captureScreenshot(
  page: Page,
  screenshotPath: string,
  expectedLocator?: Locator
) {
  await stabilize(page, expectedLocator);
  await page.screenshot({ path: screenshotPath, fullPage: true });
}
