/**
 * Filtros de Historias de éxito. En español la opción "Todo" se comparaba con 'All'
 * y dejaba la lista vacía. Solo salen historias aprobadas en la base; sin ninguna, no hay casos
 * de ejemplo, ni filtros, ni cifras.
 *
 *   QA_PORT=5300 npx playwright test -c tests/qa/playwright.qa.config.ts tests/qa/historias-filtros.local.spec.ts
 */
import { test, expect, type Page } from '@playwright/test';
import { SAFE_CONTEXT_OPTIONS, installInitState, mockSupabase } from './helpers/supabaseMock';

test.use(SAFE_CONTEXT_OPTIONS);

const CASES = [
  { lang: 'es', path: '/recursos/exito', all: 'Todo', goal: 'Cambio de Carrera', title: 'Casos de éxito' },
  { lang: 'en', path: '/resources/success-stories', all: 'All', goal: 'Career Change', title: 'Success Stories' },
] as const;

/** Historia aprobada, como llega de la base. */
const story = (id: string, goal: string) => ({
  id, name: `Persona ${id}`, role: 'Puesto de prueba', headline: `Titular ${id}`, full_story: 'Texto de prueba de la historia.',
  image_url: '/favicon.ico', industry: 'Marketing', goal, featured: false, approved: true, created_at: '2026-12-01T00:00:00Z',
});

/** Tarjetas de la rejilla que sigue a los filtros. */
const cards = (page: Page) =>
  page.locator('#stories-goal')
    .locator('xpath=ancestor::div[contains(@class,"justify-center")][1]/following-sibling::div[1]')
    .locator(':scope > div');

for (const c of CASES) {
  test(`historias (${c.lang}): "${c.all}" muestra todas y el filtro por objetivo funciona`, async ({ page, context }) => {
    await installInitState(context, { language: c.lang, theme: 'light' });
    await mockSupabase(context, { success_stories: [story('1', c.goal), story('2', c.goal), story('3', 'Freelance')] });
    await page.goto(c.path, { waitUntil: 'domcontentloaded' });

    const goal = page.getByLabel(/objetivo|goal/i);
    await expect(goal).toBeVisible({ timeout: 45_000 });
    await expect(cards(page).first()).toBeVisible();
    const total = await cards(page).count();
    expect(total).toBeGreaterThan(1);

    await goal.selectOption({ label: c.goal });
    const filtered = await cards(page).count();
    expect(filtered).toBeGreaterThan(0);
    expect(filtered).toBeLessThan(total);

    // Volver a "Todo"/"All" recupera la lista completa (antes, en español, la vaciaba)
    await goal.selectOption({ label: c.all });
    await expect(cards(page)).toHaveCount(total);
    await page.getByLabel(/sector|industr/i).selectOption({ label: c.all });
    await expect(cards(page)).toHaveCount(total);
  });

  test(`historias (${c.lang}): sin aprobadas no hay casos, filtros ni cifras`, async ({ page, context }) => {
    await installInitState(context, { language: c.lang, theme: 'light' });
    await mockSupabase(context, { success_stories: [] });
    await page.goto(c.path, { waitUntil: 'domcontentloaded' });

    await expect(page.getByRole('heading', { level: 1 })).toHaveText(c.title, { timeout: 45_000 });
    await expect(page.locator('#message')).toBeVisible();
    await expect(page.locator('#stories-goal')).toHaveCount(0);
    await expect(page.locator('main')).not.toContainText(/5[.,]000|3x|50\s?%|historia destacada|featured story/i);
  });
}
