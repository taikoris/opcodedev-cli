# Changelog

All notable releases and changes to **OpcodeDev CLI** (`opcodedev` / `opcodedev-cli`) are documented in this file.

## [0.1.0] - 2026-12-01

### Added
- **Unified Multi-SDK Engine:** Supports OpenAI Chat Completions, OpenAI Responses, Anthropic Messages, Google Gemini, and `auto` unified router protocol switching across OpcodeDev Gateway, Felo, AgentRouter, OpenRouter, Groq, DeepSeek, Mistral, Ollama, and custom endpoints.
- **Fullscreen TUI:** Interactive workspace terminal UI featuring dual-panel independent scrolling (mouse wheel + `PageUp`/`PageDown` + `Shift+PageUp`/`Shift+PageDown` / `Alt+Up`/`Alt+Down`), syntax-highlighted markdown, diff previews, `@file` & `/` autocomplete, and interactive `/setup`, `/mode`, `/approval`, `/provider`, `/model`, `/sessions`, and `/tree` pickers.
- **Granular Tool Approvals:** 5-level permission modal (`Allow once`, `Allow for session`, `Always allow` persisted to `~/.opcodedev/config.json`, `Always allow all`, and `Deny`).
- **Coding Tools & Self-Healing:** File tools (`read`, `write`, `edit`, `multi_edit`, `list_dir`, `glob`, `grep`), sandboxed `bash`, `web_fetch`/`web_search`, `todo_write`, `ask_user`, `spawn_subagent`, git checkpoints (`/undo`, `/diff`, `/commit`), and `--auto-lint` / `--auto-test` self-healing loops.
- **Extensibility & Protocols:** `SKILL.md` skills, custom agent profiles, deterministic lifecycle hooks (`command`, `http`, `prompt`), MCP stdio client, branching tree sessions, parallel git-worktree `/swarm`, YAML/JSON `recipe` runner, ACP stdio server (`opcodedev acp`), JSON-RPC `app-server`, and HTTP+SSE `daemon`.
- **Dual Binary Names:** Exposes both `opcodedev` and `opcodedev-cli` commands with seamless `~/.opcodedev` configuration support.
