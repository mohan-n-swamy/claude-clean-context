# 2026 Ecosystem Research & Design Notes — claude-clean-context — Context-Window Hygiene & Memory Blueprint

A context-window hygiene architecture and implementation blueprint that keeps always-loaded `CLAUDE.md` / `AGENTS.md` instructions compact while routing project memory and on-demand skills cleanly.

## 1. Landscape Comparison

Teams evaluating open-source options in this domain typically choose between heavyweight multi-tenant SaaS platforms, brittle no-code glue scripts, or unmaintained prototypes that hardcode single-company schemas. `claude-clean-context` occupies the self-hosted production middle ground: narrow adapter interfaces, deterministic state invariants, and zero vendor lock-in.

## 2. Standards and Agent Interoperability Applied

1. **Dual Human + Machine Discovery (`AGENTS.md`, `AI-README.md`, `llms.txt`):** Structured so AI coding assistants (Claude Code, Codex, Cursor, Windsurf, Antigravity) can inspect capabilities, required `.env` inputs, and adapter hooks without scanning thousands of lines of source code.
2. **Environment-First Configuration (12-Factor + Adapter Pattern):** Every tenant name, endpoint, threshold, and credential enters via `.env` or declarative config files.
3. **Deterministic Guardrails Before Model Calls:** Routing, validation, deduplication, and state transitions execute in deterministic code; model calls handle only unstructured synthesis or classification with schema validation.

