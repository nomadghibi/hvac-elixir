# HVAC Pro Office – Claude Code Project Instructions

## Mission
HVAC Pro Office is the core system of record for HVAC businesses.
HVAC Pro Office AI is an additive premium add-on: autonomous booking, follow-up, reminders, and revenue recovery.

## Product rule
The core platform owns customers, leads, jobs, estimates, invoices, memberships, technicians, and users.
The AI add-on owns workflows, agent runs, message drafts, action logs, outcomes, memory, and campaign definitions.
AI reads from core records and writes back only through approved service methods — no direct uncontrolled mutation of core tables from workers.

## Non-negotiables
- Do not break existing routes, schemas, or UI flows
- Prefer additive changes over rewrites
- No destructive migrations — always additive ALTER/CREATE, never DROP in production
- All AI tables must be tenant-scoped (`user_id` column matching ownership model)
- All worker actions must be auditable via `ai_actions` table
- AI may not directly mutate critical business records outside approved service methods
- All outbound customer communication must respect opt-out and quiet-hours rules
- Feature-flag all AI functionality via `ai_feature_flags` table
- Default new AI workflows to disabled until configured by tenant

## Architecture context
- **Backend**: Express/TypeScript, single monolith in `/server`
- **Frontend**: React + shadcn/ui + Tailwind + wouter router in `/client`
- **Database**: Drizzle ORM with PostgreSQL, schema in `/shared/schema.ts`
- **Events**: In-process event bus at `/server/events.ts` — extend this, don't replace it
- **Agents**: Existing orchestration at `/server/agents/index.ts` — build on it
- **Scheduling**: `node-cron` in `/server/jobs.ts` and `/server/services/scheduler.ts`
- **Cache**: Redis (production) or in-memory fallback at `/server/cache.ts`
- **Auth/tenancy**: Ownership model — `effectiveUserId()` maps team members to owner
- **Email**: Resend API at `/server/email.ts`
- **SMS**: Twilio at `/server/integrations/twilioClient.ts`
- **Routing**: 37 modular routers in `/server/routers/`, registered in `/server/routes.ts`

## Tech expectations
- TypeScript strict mode
- Small, testable modules
- Shared types for events and workflow payloads in `/shared/`
- Use existing event bus for domain events
- Existing database remains source of truth
- Use service-layer methods in `/server/storage.ts`, not random table writes
- Include migration, backend, frontend, and test updates in each task
- Vitest for unit/integration tests, Playwright for e2e

## Output expectations
When implementing:
1. Inspect current code paths first
2. State the exact files to change
3. Make the smallest safe change
4. Return full file paths
5. Add tests
6. Add telemetry / logs
7. Include rollout notes if behavior changes

## Multi-tenant safety
- Every query must filter by `user_id` (the effective owner ID)
- Never trust client-supplied tenant IDs without server validation via `effectiveUserId()`
- Workers must load tenant context explicitly
- Logs and summaries must never mix tenant data
- Use `withUserContext()` from `/server/db.ts` for RLS when applicable

## AI add-on MVP scope
1. Missed-call text-back
2. New lead acknowledgment
3. Estimate follow-up sequences
4. Invoice reminder sequences
5. Review request automation
6. Daily owner digest
7. AI Automation dashboard (overview, agents, workflows)
8. Per-tenant workflow settings
9. Audit logs for every AI action

## Avoid
- Broad refactors unless necessary
- Introducing second sources of truth
- Changing unrelated UI
- Hidden magic behavior
- Vendor lock-in abstractions unless needed now
- Monorepo restructuring — keep current `/server`, `/client`, `/shared` layout
- Replacing the existing event bus or scheduling with BullMQ (use what exists)

## Preferred delivery style
1. Concise plan
2. Implementation
3. Tests
4. Migration notes
5. Risks / follow-ups
