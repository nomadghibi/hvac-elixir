---
name: advanced-code-review
description: Performs a deep, structured code review for a project, diff, directory, or file. Use for pre-release audits, PR reviews, architecture reviews, production-readiness checks, security/performance sweeps, and overall repository health assessments.
disable-model-invocation: true
context: fork
agent: Explore
---

# Advanced Code Review

Run an audit-only code review for: `$ARGUMENTS`

If `$ARGUMENTS` is empty, review the current project root.

## Purpose

Produce a senior-level review that finds the highest-value issues first, grounded in evidence from the codebase and safe diagnostic commands. This skill is for **analysis only**. Do **not** edit files, install packages, create commits, or make changes.

## Scope resolution

Interpret `$ARGUMENTS` in this order:

1. If it looks like `diff <rev>` or contains `...` / `..`, review the diff and surrounding context.
2. If it looks like `pr <number>`, review that PR if the repo tooling supports it.
3. If it starts with `file `, review the given file plus directly related callers/callees.
4. If it starts with `dir `, review that directory and its boundaries.
5. Otherwise, treat it as a project-wide review target or plain-language instruction.

When scope is large, prioritize:
- auth and permissions
- data access and tenant boundaries
- request validation and error handling
- payment, billing, email, SMS, and webhook flows
- file upload / parsing paths
- background jobs / schedulers
- public API routes
- database schema, migrations, and RLS / authorization logic
- deployment, secrets, config, and production safety
- test/build/lint/typecheck health

## Review rules

- Stay in **read-only audit mode**.
- Never modify code, config, migrations, or documentation.
- Never run destructive commands.
- Never install dependencies.
- Never start long-running servers unless the user explicitly asked for that outside this skill.
- Prefer direct evidence: file path, symbol, and line numbers when available.
- Separate **confirmed issues** from **suspected risks**.
- Do not pad the review with low-value style nits.
- Focus on correctness, security, reliability, performance, maintainability, and production-readiness.
- If a tool or command is unavailable, continue with static analysis and say so.

## Safe diagnostics you may use when useful

Use only non-mutating commands. Prefer the repo's existing scripts if present.

Examples:
- `git status --short`
- `git diff --stat`
- `git diff --name-only <rev>`
- `git log --oneline -n 20`
- `cat package.json`, `cat pyproject.toml`, `cat Cargo.toml`, `cat go.mod`
- `npm run lint`, `npm run test`, `npm run build`, `npm run check`
- `pnpm lint`, `pnpm test`, `pnpm build`, `pnpm check`
- `yarn lint`, `yarn test`, `yarn build`
- `pytest -q`, `ruff check .`, `mypy .`
- `go test ./...`
- `cargo test`
- `dotnet test`
- `bundle exec rspec`

Only run commands that already fit the project. Do not invent a stack.

## Review workflow

Follow this workflow in order:

### 1) Establish context
- Identify primary language(s), framework(s), package manager, test runner, and deployment shape.
- Determine whether the target is a whole project, diff, directory, file, or PR.
- Identify core app surfaces: entry points, API/router layer, auth, data layer, async jobs, integrations, config, and tests.

### 2) Build a quick risk map
Create a mental map of the highest-risk areas before diving into details:
- trust boundaries
- privileged paths
- user input → processing → storage → output
- money or billing flows
- cross-tenant or cross-user access
- concurrency / async behavior
- external integrations and retries / idempotency
- release / migration risk

### 3) Inspect code and evidence
Read the most important files first. Use grep/glob/search to trace key flows end-to-end.

For every serious finding, gather:
- where it lives
- what the failure mode is
- why it matters
- what user/business/system impact it creates
- the smallest credible remediation

### 4) Evaluate across these dimensions
Review the codebase against all relevant categories:

#### Correctness
- logic bugs
- edge cases
- null/undefined handling
- race conditions
- stale state
- unhandled promise / async failures
- improper defaults
- timezone / date bugs
- serialization / parsing issues

#### Security
- auth bypass
- authorization / multi-tenant isolation gaps
- secret exposure
- unsafe deserialization
- injection risks
- XSS / CSRF / SSRF
- insecure file handling
- weak validation / sanitization
- PII leakage in logs or responses

#### Reliability
- retries without idempotency
- missing error boundaries
- partial-write hazards
- brittle external API handling
- migration hazards
- scheduler / queue failure modes
- silent failure paths

#### Performance
- N+1 queries
- repeated expensive work
- missing indexes (when inferable)
- poor caching boundaries
- oversized payloads
- blocking work in hot paths
- memory-heavy patterns
- unnecessary re-renders / recomputation

#### Maintainability
- tight coupling
- duplicated logic
- god files / god components
- unclear ownership boundaries
- brittle abstractions
- weak typing / schema drift
- dead code
- misleading naming

#### Tests and quality gates
- missing coverage for critical paths
- flaky patterns
- missing integration/e2e coverage where unit tests are insufficient
- failing or absent build / lint / typecheck signals

#### Operations and production readiness
- env/config drift
- unsafe defaults
- weak observability
- missing alerts / metrics / tracing hooks
- rollback risk
- webhook signature validation issues
- background job monitoring gaps

### 5) Rank findings
Use this severity scale:
- **P0** Critical: data loss, auth break, tenant escape, remote exploit, payment corruption, or release-blocking production risk.
- **P1** High: serious correctness, reliability, or security problem with material user/business impact.
- **P2** Medium: real issue worth fixing soon, but not release-blocking.
- **P3** Low: minor issue, cleanup, or improvement.

Also tag each finding with one of:
- confirmed
- suspected
- needs runtime verification

### 6) Produce the report
Use the report format below exactly. Keep it dense, concrete, and evidence-based.

---
# Review Report

## Scope
- Target reviewed:
- Review mode: project-wide / diff / PR / dir / file
- Stack detected:
- Commands run:

## Executive Summary
- Overall assessment:
- Release recommendation: ready / caution / not ready
- Top 3 risks:

## Findings

For each finding, use this structure:

### [Severity] Short title
- Status: confirmed / suspected / needs runtime verification
- Category: correctness / security / reliability / performance / maintainability / tests / ops
- Location: `path/to/file` (and symbol/function/class if known)
- Problem:
- Impact:
- Evidence:
- Recommended fix:

## Strengths
- Briefly note what is solid and should be preserved.

## Coverage Gaps
- Critical paths that are under-tested or not validated.

## Quick Wins
- High-leverage fixes that are low effort.

## Release Blockers
- List only blockers. If none, say `None identified`.

## Suggested Remediation Order
1. ...
2. ...
3. ...

## Notes
- Mention uncertainty, unavailable tooling, or places where runtime verification is still needed.
---

## Quality bar for your output

- Prefer 5 to 12 substantive findings over 40 shallow comments.
- Mention exact file paths whenever possible.
- If line numbers are available, include them.
- If you ran checks and they passed, say that.
- If you could not confirm something, say that explicitly.
- If the repo is strong, say so; do not invent problems.
- End with a direct verdict on whether the project is production-ready for its apparent use case.

## Optional support files
- Severity rubric: `docs/severity-rubric.md`
- Review checklist: `docs/review-checklist.md`
- Report template: `templates/review-report-template.md`
- Usage examples: `examples/usage.md`
