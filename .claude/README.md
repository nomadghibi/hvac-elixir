# .claude/ Directory

This directory contains Claude Code project-specific instructions, templates, and tools for AI-assisted development.

---

## 📁 Directory Structure

```
.claude/
├── PROJECT_INSTRUCTIONS.md      # Master prompt and development guidelines
├── README.md                     # This file
├── settings.local.json          # Local Claude Code settings (gitignored)
├── skills.core.json             # Claude Code skills configuration
├── auth-skill/                   # Authentication-related skill templates
├── checklists/                   # Development and security checklists
├── scripts/                      # Automation scripts for common tasks
└── templates/                    # Code templates for common patterns
    ├── express/                  # Express.js route templates
    └── django/                   # Django templates (legacy/reference)
```

---

## 🎯 Purpose

This directory serves as the **central hub** for AI-assisted development on the HVAC Management Platform. It contains:

1. **Project Instructions** - Master prompt defining constraints, tech stack, and working style
2. **Development Tools** - Scripts, checklists, and templates to accelerate development
3. **Configuration** - Claude Code settings and skill definitions
4. **Reference Materials** - Code patterns and best practices specific to this project

---

## 📋 Key Files

### PROJECT_INSTRUCTIONS.md
**The master prompt for this project.**

Contains:
- Role and goal definition
- Tech stack canonical reference
- Core guardrails (what NOT to break)
- Allowed tasks and working style
- Output format expectations

**When to use:** Share this with Claude at the start of any new development session to ensure consistent behavior and respect for project constraints.

### settings.local.json
Local Claude Code settings (not committed to git).

Contains user-specific preferences and configurations.

### skills.core.json
Claude Code skills configuration.

Defines custom skills and workflows available in this project.

---

## 🛠️ Subdirectories

### auth-skill/
Authentication and security-related templates and examples.

**Contents:**
- README with auth skill overview
- Example implementations
- Security best practices

**When to use:** Adding new authentication flows, security features, or audit logging.

### checklists/
Development and security checklists.

**Contents:**
- `auth_security_checklist.md` - Security review checklist for auth features

**When to use:** Before deploying auth-related changes, reviewing security posture.

### scripts/
Automation scripts for common development tasks.

**Contents:**
- `run_auth_tests.sh` - Run authentication-related tests
- `scan_auth_security.sh` - Security scanning for auth code

**When to use:** CI/CD, local testing, security audits.

### templates/
Code templates for common patterns in this project.

**Contents:**
- `express/` - Express.js route templates (login, signup, etc.)
- `django/` - Django templates (legacy/reference)

**When to use:** Creating new routes, implementing standard patterns, ensuring consistency.

---

## 🚀 How to Use This Directory

### For Developers

1. **Starting a new feature?**
   - Review `PROJECT_INSTRUCTIONS.md` for constraints
   - Check `templates/` for relevant code patterns
   - Use `checklists/` to ensure completeness

2. **Working with AI assistance?**
   - Share `PROJECT_INSTRUCTIONS.md` with Claude
   - Reference specific templates from `templates/`
   - Run scripts from `scripts/` for testing

3. **Modifying authentication?**
   - Review `auth-skill/README.md`
   - Follow `checklists/auth_security_checklist.md`
   - Use templates from `templates/express/`

### For Claude Code

When you see instructions to "use Claude Code project instructions":
1. Read `PROJECT_INSTRUCTIONS.md`
2. Follow the guidelines and constraints
3. Use templates from `templates/` when applicable
4. Reference `auth-skill/` for auth-related work

---

## 📝 Adding New Files

When adding new files to this directory:

1. **Documentation** - Add markdown files with clear structure
2. **Scripts** - Ensure they're executable and well-commented
3. **Templates** - Include usage examples and comments
4. **Update this README** - Keep the directory structure current

---

## 🔒 Git Configuration

**Files that should be committed:**
- `PROJECT_INSTRUCTIONS.md`
- `README.md`
- `skills.core.json`
- `auth-skill/`
- `checklists/`
- `scripts/`
- `templates/`

**Files that should NOT be committed:**
- `settings.local.json` (user-specific)
- Any files containing secrets or credentials
- Temporary files

---

## 🎓 Learning Resources

### Understanding This Project
- Review `../PRODUCTION_READINESS_REPORT.md` for current status
- Check `../TECH_STACK.md` for technical details
- Read `PROJECT_INSTRUCTIONS.md` for development philosophy

### Claude Code Documentation
- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
- [Custom Skills Guide](https://docs.anthropic.com/claude-code/skills)
- [Project Instructions Best Practices](https://docs.anthropic.com/claude-code/project-instructions)

---

## 🤝 Contributing

When contributing to this directory:

1. **Keep it focused** - Only add files that support AI-assisted development
2. **Document well** - Every file should have clear purpose and usage
3. **Follow conventions** - Match existing file structures and naming
4. **Test templates** - Ensure code templates work in the current project context

---

## 📞 Questions?

- Review `PROJECT_INSTRUCTIONS.md` first
- Check `../PRODUCTION_READINESS_REPORT.md` for project status
- Consult `../TECH_STACK.md` for technical details

---

**Directory Created:** December 4, 2025
**Last Updated:** December 4, 2025
**Maintained By:** Development Team
