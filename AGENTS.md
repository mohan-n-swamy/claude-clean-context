# AGENTS.md — claude-clean-context — Context-Window Hygiene & Memory Blueprint

Read this file first before modifying `claude-clean-context`.

## Purpose

A context-window hygiene architecture and implementation blueprint that keeps always-loaded `CLAUDE.md` / `AGENTS.md` instructions compact while routing project memory and on-demand skills cleanly.

## Commands

```bash
ls doctrine/ blueprint/ docs/
cat doctrine/CLAUDE.md.template
```

## Module Map

  - `README.md & AI-README.md`: Human quickstart and machine-readable adaptation guide
  - `docs/`: PRD, Working-Backwards PR-FAQ, HLD, LLD, and 2026 research notes

## Invariants

1. Keep all organization names, credentials, domains, and thresholds in `.env` or external config files. Never hardcode company names, host IPs, or secrets in source files.
2. Deterministic business logic belongs in code and lookup tables, not inside LLM prompts.
3. Update `docs/HLD.md`, `docs/LLD.md`, and `.env.example` in the same commit whenever an interface or environment variable changes.
4. Run the repository smoke check and secret scan before opening a pull request.
