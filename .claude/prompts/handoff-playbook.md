# Handoff Playbook (Claude Code)
## HVAC Platform Feature Development Workflow

This playbook provides structured workflows for planning and implementing new features in the HVAC Management Platform.

---

## Workflow 1: New Feature Planning

When I say **"plan new feature [feature-name]"**, execute these in order:

### 1. Requirements Gathering
**Skill:** Custom planning agent or direct discussion
**Output:** `/docs/features/[feature-name]/requirements.md`
**Contains:**
- Feature overview and business value
- User stories (As a [role], I want [action], so that [benefit])
- Success criteria
- Technical constraints
- Security/compliance considerations

### 2. Technical Design
**Skill:** Use claude-code-guide or architecture planning
**Output:** `/docs/features/[feature-name]/technical-design.md`
**Contains:**
- Database schema changes (new tables, columns, indexes)
- API endpoints (routes, methods, request/response schemas)
- Frontend components (pages, forms, UI components)
- Integration points (Stripe, Resend, etc.)
- Performance considerations
- Security measures

### 3. Acceptance Criteria
**Output:** `/docs/features/[feature-name]/acceptance.feature` (Gherkin)
**Example:**
```gherkin
Feature: Equipment Maintenance Tracking
  As a technician
  I want to log maintenance activities
  So that we have a complete service history

  Scenario: Log routine maintenance
    Given I am logged in as a technician
    And I am viewing a job
    When I click "Log Maintenance"
    And I fill in maintenance details
    And I click "Save"
    Then the maintenance record is saved
    And the equipment history is updated
```

### 4. Implementation Checklist
**Output:** `/docs/features/[feature-name]/checklist.md`
**Contains:**
- [ ] Database migration created and tested
- [ ] Backend API endpoints implemented
- [ ] Frontend components created
- [ ] Form validation with Zod schemas
- [ ] API integration with React Query
- [ ] Tests written and passing
- [ ] Documentation updated
- [ ] Security review completed
- [ ] Performance tested

---

## Workflow 2: Database Changes

When I say **"plan database migration for [feature]"**, use:

**Skill:** database-migration-creator
**Process:**
1. Review current schema in `/db/schema.ts`
2. Design new tables/columns with proper types
3. Create indexes for foreign keys and frequently queried fields
4. Write migration SQL with `IF NOT EXISTS` guards
5. Create rollback plan
6. Document impact and testing steps

**Output:** `/db/migrations/XXXX_[migration-name].sql`
**Apply Script:** `apply-[migration-name].cjs`

---

## Workflow 3: API Development

When I say **"create API for [feature]"**, follow:

### 1. API Specification
**Output:** `/docs/api/[feature]-api.md`
**Contains:**
- Endpoint definitions (method, path, auth)
- Request schemas (Zod validation)
- Response schemas (success/error)
- Example requests/responses
- Error codes and handling
- Rate limiting considerations

### 2. Implementation
**Files to modify:**
- `/server/routes.ts` - Add routes
- `/server/[feature].ts` - Business logic
- `/db/schema.ts` - Database queries
- `/shared/types.ts` - TypeScript types

### 3. Frontend Integration
**Files to modify:**
- `/client/src/lib/api.ts` - API client functions
- `/client/src/hooks/use-[feature].ts` - React Query hooks
- `/client/src/pages/[feature]-page.tsx` - UI components

---

## Workflow 4: Security Review

When I say **"security review for [feature]"**, use:

**Skill:** secure-auth-workflow
**Check:**
- [ ] Authentication required on all sensitive endpoints
- [ ] Authorization (user can only access their own data)
- [ ] Input validation (Zod schemas on all inputs)
- [ ] SQL injection prevention (Drizzle ORM parameterized queries)
- [ ] XSS prevention (React escapes by default)
- [ ] Rate limiting on API endpoints
- [ ] Sensitive data not logged
- [ ] HTTPS enforced in production
- [ ] CORS configured correctly

---

## Workflow 5: Performance Optimization

When I say **"optimize [feature] performance"**, use:

**Skill:** performance-optimizer
**Check:**
- [ ] Database indexes on foreign keys and WHERE clauses
- [ ] Efficient queries (no N+1 problems)
- [ ] Frontend code splitting (lazy load heavy components)
- [ ] API response pagination for large datasets
- [ ] Caching strategy (React Query cache times)
- [ ] Bundle size impact (keep chunks < 1MB)

---

## Workflow 6: Testing

When I say **"create tests for [feature]"**, use:

**Skill:** testing-suite-creator
**Create:**
1. Unit tests for business logic
2. API integration tests
3. E2E tests for critical user flows
4. Security tests (auth, validation)
5. Performance tests (query times)

---

## Workflow 7: Production Deployment

When I say **"deploy [feature] to production"**, follow:

### Pre-Deployment Checklist
- [ ] All tests passing
- [ ] Security review completed
- [ ] Performance tested
- [ ] Documentation updated
- [ ] Database migration ready
- [ ] Environment variables configured

### Deployment Steps
1. Apply database migration to production
2. Push code to GitHub (triggers auto-deploy)
3. Verify deployment health
4. Test feature in production
5. Monitor logs for errors

**Skill:** deployment-automation (for CI/CD setup)

---

## File Structure Convention

```
/docs/
  /features/
    /[feature-name]/
      requirements.md
      technical-design.md
      acceptance.feature
      checklist.md
  /api/
    [endpoint]-api.md
  /testing/
    [feature]-tests.md
  /config/
    [config-name].md

/db/
  /migrations/
    XXXX_[migration-name].sql

/.claude/
  /prompts/
    skill-runner.md (this file's companion)
    handoff-playbook.md (this file)
  skills.core.json
```

---

## Workflow 8: Complete Planning Chain (New Module from Scratch)

When I say **"run core planning for [module-name]"**, execute these skills in order:

### Planning Phase
1. **product-requirements-drafter** → `/docs/prd/[module-name].md`
2. **user-stories-generator** → `/docs/backlog/[module-name]-backlog.json`
3. **acceptance-criteria-writer** → `/docs/acceptance/[module-name].feature`
4. **ux-wireframe-designer** → `/docs/wireframes/[module-name]-wireframes.yaml`
5. **ui-component-inventory** → `/docs/ui-inventory/[module-name]-components.json`

### Implementation Phase
6. **database-schema-modeler** → Design database schema
7. **api-spec-writer** → `/docs/api/[module-name]-api.md`
8. **frontend-scaffold-generator** → Create React components
9. **api-server-scaffold** → Create Express endpoints

### Validation Phase
10. **security review** → secure-auth-workflow
11. **performance check** → performance-optimizer
12. **acceptance tests** → acceptance-criteria-writer (already done in step 3)

This workflow is ideal for adding entirely new modules like:
- Equipment maintenance tracking
- Proposal templates library
- Customer portal
- Mobile technician app
- Reporting dashboard expansion

---

## Quick Command Reference

Copy these into Claude Code chat:

### Complete Planning Chain (New Module)
```
Run core planning for: [module-name]
Follow handoff playbook workflow 8
Execute skills: product-requirements-drafter → user-stories-generator → acceptance-criteria-writer → ux-wireframe-designer → ui-component-inventory
```

### Start Feature Planning (Existing Platform)
```
Plan new feature: [feature-name]
Follow handoff playbook workflow 1
```

### Database Migration
```
Create database migration for: [feature-description]
Use skill: database-migration-creator
```

### API Development
```
Create API endpoints for: [feature-name]
Follow handoff playbook workflow 3
```

### Security Review
```
Perform security review for: [feature-name]
Use skill: secure-auth-workflow
```

### Performance Check
```
Optimize performance for: [feature-name]
Use skill: performance-optimizer
```

---

## HVAC Platform Conventions

### Coding Standards
- TypeScript strict mode enabled
- Zod for all validation (backend + frontend)
- React Hook Form for forms
- TanStack React Query for API calls
- Drizzle ORM for database queries
- ESLint + Prettier for code formatting

### Security Standards
- All passwords hashed with bcrypt (10 rounds)
- MFA available for all users (TOTP)
- Rate limiting on all auth endpoints
- Session management with Passport.js
- CORS configured for production domains
- No sensitive data in logs or client-side

### Performance Standards
- Database queries < 50ms (with indexes)
- Initial page load < 2s
- Route code splitting (lazy loading)
- Bundle chunks < 1MB
- API responses < 200ms

### Database Standards
- All foreign keys have indexes
- All status fields have indexes
- Composite indexes for common queries
- Partial indexes for conditional queries
- Migration scripts with IF NOT EXISTS

---

## Available Skills Summary (21 Total)

### Production & Operations (Original 10)
1. performance-optimizer
2. secure-auth-workflow
3. database-migration-creator
4. production-readiness-reviewer
5. api-documentation-generator
6. environment-config-manager
7. frontend-code-splitter
8. testing-suite-creator
9. deployment-automation
10. error-monitoring-setup

### Planning & Design (5 New)
11. product-requirements-drafter
12. user-stories-generator
13. acceptance-criteria-writer
14. ux-wireframe-designer
15. ui-component-inventory

### Implementation & Integration (6 New)
16. frontend-scaffold-generator
17. api-spec-writer
18. api-server-scaffold
19. database-schema-modeler
20. payments-integrator
21. performance-budgets-enforcer

---

**Last Updated:** December 4, 2025
**Platform Status:** 90% Production Ready
**Next Review:** After implementing 3 major features
