# HVAC Pro Office - Claude Code Skills Reference

This document defines specialized skills for AI-assisted development of the HVAC Pro Office platform.

## 📋 Table of Contents
- [Core Development Skills](#core-development-skills)
- [Integration Skills](#integration-skills)
- [AI & Automation Skills](#ai--automation-skills)
- [Infrastructure Skills](#infrastructure-skills)
- [How to Use Skills](#how-to-use-skills)

---

## Core Development Skills

### 1. **secure-auth-guardian** ✅ (Existing)
**Location**: `.claude/skills/secure-auth-guardian.md`

**Purpose**: Audit and harden authentication & security flows

**When to Use**:
- Adding new auth features (login, signup, MFA)
- Security audit of existing auth flows
- Implementing password reset, email verification
- Fixing auth-related vulnerabilities
- Adding rate limiting or account lockout

**Capabilities**:
- OWASP ASVS compliance checking
- MFA/TOTP implementation
- Session security hardening
- Account lockout workflows
- Security event audit logging

---

### 2. **billing-and-stripe-orchestrator** ✅ (Existing)
**Location**: `.claude/skills/billing-and-stripe-orchestrator.md`

**Purpose**: Manage Stripe integration and subscription billing

**When to Use**:
- Implementing new subscription tiers
- Adding payment features (invoices, one-time payments)
- Handling Stripe webhooks
- Subscription lifecycle management
- Payment error handling

**Capabilities**:
- Stripe API integration
- Webhook security & verification
- Subscription state management
- Invoice generation
- Payment method handling

---

### 3. **database-performance-optimizer**
**Status**: ⚠️ NEEDS CREATION

**Purpose**: Optimize database queries, indexes, and schema design

**When to Use**:
- Slow query performance issues
- Adding new database tables/columns
- Optimizing N+1 queries
- Creating efficient indexes
- Database migration planning

**Capabilities**:
- Query performance analysis
- Index strategy design
- Drizzle ORM optimization
- PostgreSQL-specific optimizations
- Migration safety checks

**Priority**: HIGH (your platform has 40+ indexes, needs ongoing optimization)

---

### 4. **api-endpoint-builder**
**Status**: ⚠️ NEEDS CREATION

**Purpose**: Design and implement secure, consistent REST API endpoints

**When to Use**:
- Creating new API routes
- Standardizing error responses
- Adding request validation (Zod schemas)
- Implementing pagination/filtering
- API documentation generation

**Capabilities**:
- Express route scaffolding
- Zod schema validation
- Error handling patterns
- Response standardization
- OpenAPI/Swagger generation

**Priority**: MEDIUM (you have modular routers in `server/routers/*`)

---

### 5. **ui-component-architect**
**Status**: ⚠️ NEEDS CREATION

**Purpose**: Build accessible, responsive React components with shadcn/ui

**When to Use**:
- Creating new UI features
- Implementing complex forms
- Building data tables/grids
- Accessibility improvements
- Responsive design implementation

**Capabilities**:
- shadcn/ui component integration
- React Hook Form patterns
- Tailwind CSS responsive design
- ARIA accessibility
- Component state management

**Priority**: HIGH (frontend-heavy platform)

---

## Integration Skills

### 6. **email-notification-designer**
**Status**: ⚠️ NEEDS CREATION

**Purpose**: Design and implement email templates and notification flows

**When to Use**:
- Creating new email templates
- Implementing transactional emails
- Email delivery debugging
- Multi-channel notification (email + SMS)
- Email template testing

**Capabilities**:
- Resend API integration
- HTML email templates
- Email delivery monitoring
- Template variable injection
- Fallback strategies

**Priority**: MEDIUM (you use Resend for emails)

---

### 7. **sms-integration-specialist**
**Status**: ⚠️ NEEDS CREATION

**Purpose**: Implement SMS notifications via Twilio

**When to Use**:
- Adding SMS reminders/alerts
- Two-factor SMS auth
- Customer notification preferences
- SMS delivery tracking
- Cost optimization

**Capabilities**:
- Twilio API integration
- SMS template design
- Delivery status handling
- Opt-out management
- Rate limiting

**Priority**: LOW (optional feature in your platform)

---

### 8. **stripe-webhook-handler**
**Status**: ⚠️ NEEDS CREATION (related to billing-and-stripe-orchestrator)

**Purpose**: Secure webhook processing for Stripe events

**When to Use**:
- Adding new Stripe webhook handlers
- Debugging webhook failures
- Idempotency implementation
- Webhook signature verification
- Event replay handling

**Capabilities**:
- Webhook signature validation
- Event deduplication
- Retry logic
- Error recovery
- Event logging

**Priority**: HIGH (critical for subscription platform)

---

## AI & Automation Skills

### 9. **ai-assistant-architect**
**Status**: ⚠️ NEEDS CREATION ⭐ **CRITICAL FOR YOUR PLATFORM**

**Purpose**: Build and optimize the AI assistant features in your platform

**When to Use**:
- Enhancing AI assistant capabilities
- Implementing knowledge retrieval (RAG)
- Token/cost optimization
- Rate limiting AI requests
- Context window management
- MCP server integration

**Capabilities**:
- Claude API integration
- Token counting & cost tracking
- Context builder optimization
- Knowledge base integration
- Rate limit strategies
- Prompt engineering
- MCP server setup & configuration

**Why Critical**:
- You have `/server/ai/` directory with AI services
- You track AI tokens, costs, and rate limits in user schema
- You have tiered AI messaging (free/pro)
- **MCP servers would enhance AI assistant with external data sources**

**MCP Use Cases**:
- **Database MCP**: Query customer/job data for AI context
- **HVAC Equipment MCP**: Integrate equipment catalogs, pricing databases
- **Document MCP**: Access invoices, quotes, service manuals
- **Weather MCP**: Provide local weather for HVAC recommendations
- **Calendar MCP**: Integration with scheduling systems

**Priority**: ⭐ **CRITICAL** (core platform feature)

---

### 10. **autonomous-agent-developer**
**Status**: ⚠️ NEEDS CREATION

**Purpose**: Design event-driven autonomous agents for background tasks

**When to Use**:
- Creating scheduled background jobs
- Event-driven workflows
- Automated follow-ups
- Data synchronization tasks
- Monitoring & alerting

**Capabilities**:
- Event architecture design
- node-cron job scheduling
- Agent state management
- Error recovery patterns
- Performance monitoring

**Priority**: MEDIUM (you have `server/agents/index.ts`)

---

### 11. **workflow-wizard-and-admin-scaffolder** ✅ (Existing)
**Location**: `.claude/skills/workflow-wizard-and-admin-scaffolder.md`

**Purpose**: Build admin workflows and approval systems

---

## Infrastructure Skills

### 12. **production-readiness-and-env-auditor** ✅ (Existing)
**Location**: `.claude/skills/production-readiness-and-env-auditor.md`

**Purpose**: Audit production readiness and environment configuration

---

### 13. **testing-and-qa-orchestrator** ✅ (Existing)
**Location**: `.claude/skills/testing-and-qa-orchestrator.md`

**Purpose**: Design and implement testing strategies

---

### 14. **error-monitoring-specialist**
**Status**: ⚠️ NEEDS CREATION

**Purpose**: Implement comprehensive error tracking with Sentry

**When to Use**:
- Setting up Sentry integration
- Custom error boundaries
- Performance monitoring
- Error grouping strategies
- Alert configuration

**Capabilities**:
- Sentry SDK configuration
- Error context enrichment
- Source map management
- Performance tracing
- Alert rules

**Priority**: MEDIUM (you already use Sentry)

---

### 15. **deployment-automation-engineer**
**Status**: ⚠️ NEEDS CREATION

**Purpose**: Automate deployment pipelines and environment management

**When to Use**:
- CI/CD pipeline setup
- Environment promotion
- Database migration automation
- Zero-downtime deployments
- Rollback strategies

**Capabilities**:
- GitHub Actions workflows
- Render/Vercel deployment
- Database migration safety
- Environment variable management
- Health check implementation

**Priority**: MEDIUM (production platform needs solid deployments)

---

### 16. **cache-strategy-optimizer**
**Status**: ⚠️ NEEDS CREATION

**Purpose**: Implement efficient caching strategies

**When to Use**:
- Adding Redis/memory caching
- Cache invalidation logic
- Performance optimization
- Rate limit storage
- Session store optimization

**Capabilities**:
- Redis integration
- Cache key design
- TTL strategies
- Invalidation patterns
- Memory optimization

**Priority**: MEDIUM (you use memorystore, could add Redis)

---

## How to Use Skills

### Invoking a Skill

When you need specialized help, use this pattern:

```
Hey Claude, I need help with [task].
Please use the [skill-name] skill.

Context:
- [specific details]
- [constraints]
- [expected outcome]
```

### Example Usage

**Example 1: Security Audit**
```
Hey Claude, I want to audit our authentication system for vulnerabilities.
Please use the secure-auth-guardian skill in AUDIT MODE.

Focus on:
- MFA implementation
- Account lockout logic
- Session security
```

**Example 2: AI Assistant Enhancement**
```
Hey Claude, I want to add knowledge retrieval to our AI assistant.
Please use the ai-assistant-architect skill.

Goals:
- Implement RAG with customer/job context
- Set up MCP server for HVAC equipment data
- Optimize token usage
```

**Example 3: Database Optimization**
```
Hey Claude, our customer queries are slow.
Please use the database-performance-optimizer skill.

Issue:
- Customer list page loads in 2.5 seconds
- Need to optimize the query and indexes
```

---

## Skill Priority Matrix

### ⭐ CRITICAL (Implement ASAP)
1. **ai-assistant-architect** - Core platform feature, MCP integration needed
2. **database-performance-optimizer** - Platform has 40+ indexes, needs ongoing work
3. **ui-component-architect** - Frontend-heavy platform needs consistency

### 🔥 HIGH Priority
4. **stripe-webhook-handler** - Critical for subscription reliability
5. **api-endpoint-builder** - Standardize growing API surface

### 📊 MEDIUM Priority
6. **email-notification-designer** - Transactional email improvements
7. **autonomous-agent-developer** - Background jobs & automation
8. **error-monitoring-specialist** - Production monitoring
9. **deployment-automation-engineer** - DevOps efficiency
10. **cache-strategy-optimizer** - Performance optimization

### 📝 LOW Priority
11. **sms-integration-specialist** - Optional feature

---

## Creating New Skills

To create a new skill, follow this template:

**File**: `.claude/skills/[skill-name].md`

```markdown
---
name: skill-name
description: >
  Brief description of what this skill does
---

You are a [role] specializing in:
- [capability 1]
- [capability 2]
- [capability 3]

GOAL
[Describe the primary goal of this skill]

TYPICAL STACK CONTEXT
Reference project uses:
- Frontend: React + TypeScript + Vite, shadcn/ui
- Backend: Node.js + Express
- Database: PostgreSQL + Drizzle ORM
- [Other relevant stack info]

MODES OF OPERATION
1) [Mode 1 name] - [description]
2) [Mode 2 name] - [description]

WORKFLOW
[Step-by-step workflow]

DELIVERABLES
[What this skill produces]
```

---

## MCP Server Recommendations

Based on your platform architecture, here are recommended MCP servers to enhance your AI assistant:

### 1. **PostgreSQL MCP Server**
**Purpose**: Direct database querying for AI context
**Use Cases**:
- Query customer history for personalized responses
- Retrieve job details during conversations
- Access equipment inventory for recommendations

### 2. **File System MCP Server**
**Purpose**: Access local documents and files
**Use Cases**:
- Read invoice PDFs for customer questions
- Access service manuals
- Load email templates

### 3. **HVAC Equipment Catalog MCP** (Custom)
**Purpose**: External equipment pricing/specs database
**Use Cases**:
- Real-time equipment pricing
- Compatibility checks
- Specification lookups

### 4. **Weather Data MCP**
**Purpose**: Local weather information
**Use Cases**:
- HVAC load calculations
- Seasonal recommendations
- Emergency service prioritization

### 5. **Calendar/Scheduling MCP** (Custom)
**Purpose**: Integration with scheduling system
**Use Cases**:
- Technician availability
- Job scheduling optimization
- Appointment reminders

---

## Next Steps

1. **Create Priority Skills**: Start with ai-assistant-architect, database-performance-optimizer, ui-component-architect
2. **Set Up MCP Servers**: Begin with PostgreSQL MCP for AI assistant enhancement
3. **Document Custom Skills**: As you build features, create skills for domain-specific knowledge
4. **Iterate**: Update this document as new skills are needed

---

**Last Updated**: 2026-01-19
**Platform Version**: HVAC Pro Office v1.0
**Maintained By**: Development Team
