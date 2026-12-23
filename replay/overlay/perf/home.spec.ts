import { expect, test } from '@playwright/test';

// The app has this one page.
test('home', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/');
    await expect(page.getByText('Link 30', { exact: true })).toBeVisible();
    await expect(page.getByText('YouTube', { exact: true })).toBeVisible();
  });
});
