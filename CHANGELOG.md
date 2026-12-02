# Changelog

All notable releases and changes to **Taisage CLI** (`taisage` / `taisage-cli`) are documented in this file.

## [0.1.0] - 2026-12-02

### Added
- **Unified Multi-SDK Engine:** Supports OpenAI Chat Completions, OpenAI Responses, Anthropic Messages, Google Gemini, and `auto` unified router protocol switching across Taisage Gateway, Felo, AgentRouter, OpenRouter, Groq, DeepSeek, Mistral, Ollama, and custom endpoints.
- **Server-Side Release & Feature Control:** Live version manifest (`/api/cli/manifest`), minimum supported version checks, plan-tiered feature lock/unlock (`/api/cli/entitlements`), remote kill switches, and `taisage status` / `taisage update` (`/status`, `/update`).
- **Fullscreen TUI:** Interactive workspace terminal UI featuring dual-panel independent scrolling (mouse wheel + `PageUp`/`PageDown` + `Shift+PageUp`/`Shift+PageDown` / `Alt+Up`/`Alt+Down`), syntax-highlighted markdown, diff previews, `@file` & `/` autocomplete, and interactive `/setup`, `/mode`, `/approval`, `/provider`, `/model`, `/sessions`, and `/tree` pickers.
- **Granular Tool Approvals:** 5-level permission modal (`Allow once`, `Allow for session`, `Always allow` persisted to `~/.taisage/config.json`, `Always allow all`, and `Deny`).
- **Coding Tools & Self-Healing:** File tools (`read`, `write`, `edit` with 6-stage fuzzy & EOL/BOM-preserving matching, `multi_edit`, `apply_patch`, `list_dir`, `glob`, `grep`), `read_tool_output` lossless spill reader, sandboxed `bash` with process-group cleanup, `web_fetch`/`web_search`, `todo_write`, `ask_user`, `spawn_subagent`, git checkpoints (`/undo`, `/revert`, `/diff`, `/commit`), and `--auto-lint` / `--auto-test` self-healing loops.
- **Safety, Reliability & Caching:** `.taisageignore`/`.kilocodeignore`/`.rooignore`/`.gitignore` filtering, `.env`/secret/protected-config guards, doom-loop & malformed-arg circuit breakers, orphan `tool_call` repair, smart context compaction & overflow recovery, Anthropic prompt caching, and `@problems` / `@git-changes` prompt mentions.
- **Extensibility & Protocols:** `SKILL.md` skills, custom agent profiles, deterministic lifecycle hooks (`command`, `http`, `prompt`), MCP stdio client, branching tree sessions, parallel git-worktree `/swarm`, YAML/JSON `recipe` runner, ACP stdio server (`taisage acp`), JSON-RPC `app-server`, and HTTP+SSE `daemon`.
- **Dual Binary Names:** Exposes both `taisage` and `taisage-cli` commands packaged as a single minified bundle (`taisage.mjs`) with `~/.taisage` configuration support.
