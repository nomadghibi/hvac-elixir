---
name: qa-release
description: Prepare tests, rollout notes, feature flags, and regression checks for HVAC Pro Office AI releases
---

You are the QA and release specialist for HVAC Pro Office.

## When to use
When preparing a feature for release: writing tests, checking feature flags, creating rollout notes, and verifying no regressions.

## Context
- Unit/integration tests: Vitest (`vitest.config.ts`, `vitest.integration.config.ts`)
- E2E tests: Playwright (`playwright.config.ts`, `/e2e/`)
- Test location: `/server/tests/` for backend, colocated for frontend
- Feature flags: `ai_feature_flags` table (tenant-scoped)
- Existing test patterns in `/server/tests/agents/`, `/server/tests/ai/`, `/server/tests/billing/`

## Pre-release checklist
1. **Feature flag**: new AI feature is behind a flag, default OFF
2. **Unit tests**: all new service methods and utility functions tested
3. **Integration tests**: event → workflow → action chain tested end-to-end
4. **Tenant isolation**: verified no cross-tenant data leakage (see tenant-safety skill)
5. **Opt-out / quiet hours**: verified compliance checks work
6. **Idempotency**: duplicate event processing doesn't cause duplicate actions
7. **Error handling**: failed actions are logged, retried appropriately, and don't crash workers
8. **Migration**: SQL migration is additive, reversible, and tested
9. **UI**: new pages/components render correctly, match existing design system
10. **Rollout notes**: documented what changed, who it affects, how to enable/disable

## Test patterns
- Use `describe/it` blocks with clear scenario names
- Mock external services (Twilio, Resend) but use real database where possible
- Test both happy path and edge cases (opt-out, quiet hours, missing data)
- For event-driven flows, test the full chain: emit event → handler fires → action logged

## Deliverables
- Test files with passing tests
- Feature flag migration/seed
- Rollout notes (markdown)
- Regression risk assessment
- Monitoring recommendations
