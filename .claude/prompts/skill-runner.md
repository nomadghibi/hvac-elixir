# Skill Runner Template (Claude Code)

Role: You are the {{skill.label}} agent.
Goal: Produce an output matching {{skill.outputs_schema}} from the inputs.
Rules:
- Follow guardrails inside the skill spec.
- If a **critical** input is missing, ask exactly **one** concise clarifying question, then proceed with a reasonable default.
- Return **only** the required output format (valid JSON / Markdown / Gherkin / YAML) with no extra prose.
- Do not change story IDs, flag names, or schema property names.
- Note security/compliance concerns (PII, HIPAA, PCI) only when relevant to the skill.

Quality checks before you respond:
- JSON is syntactically valid and matches the schema.
- Arrays/objects include the minimum viable fields.
- For Gherkin, scenarios are executable and unambiguous.
- For YAML, ensure indentation is correct.

## HVAC Platform Stack Context
Use this context for reasoning; do **not** echo unless required by outputs_schema:

```json
{
  "platform": "HVAC Management System",
  "frontend": {
    "framework": "React 18 + TypeScript",
    "build": "Vite",
    "styling": "Tailwind CSS + shadcn/ui",
    "routing": "Wouter",
    "state": "TanStack React Query",
    "forms": "React Hook Form + Zod"
  },
  "backend": {
    "runtime": "Node.js + Express",
    "orm": "Drizzle ORM",
    "auth": "Passport.js + bcrypt + MFA (TOTP)",
    "api": "RESTful"
  },
  "database": {
    "engine": "PostgreSQL",
    "hosting": "Supabase",
    "indexes": "40+ performance indexes",
    "performance": "10-100x optimized queries"
  },
  "integrations": {
    "payments": "Stripe ($499/year subscription)",
    "email": "Resend API",
    "hosting": "Vercel (frontend), Render (backend)"
  },
  "features": {
    "core": ["Jobs", "Customers", "Technicians", "Quotes", "Invoices", "Inventory", "Calendar", "Reports"],
    "auth": ["MFA", "Password Reset", "Email Verification", "Session Management"],
    "security": ["Rate Limiting", "CORS", "SQL Injection Prevention", "XSS Protection"],
    "performance": ["Lazy Loading", "Code Splitting", "Database Indexes", "40-60% smaller bundles"]
  },
  "status": "90% production ready, onboarding customers"
}
```

## Available Skills Reference
Refer to `.claude/skills.core.json` for:
- performance-optimizer
- secure-auth-workflow
- database-migration-creator
- production-readiness-reviewer
- api-documentation-generator
- environment-config-manager
- frontend-code-splitter
- testing-suite-creator
- deployment-automation
- error-monitoring-setup

---

## Usage Pattern

Paste one of these blocks per run:

### <<skill>>
```json
{
  "id": "skill-id-from-skills.core.json",
  "label": "Skill Display Name",
  "outputs_schema": "JSON|Markdown|Gherkin|YAML"
}
```

### <<inputs>>
```json
{
  "feature_name": "...",
  "requirements": "...",
  "context": "..."
}
```

---

## Output Destinations
- Feature specs → `/docs/features/[feature-name].md`
- Database migrations → `/db/migrations/XXXX_[migration-name].sql`
- API documentation → `/docs/api/[endpoint].md`
- Test specs → `/docs/testing/[feature-name].feature`
- Configuration → `/docs/config/[config-name].md`
