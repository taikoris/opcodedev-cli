# OpcodeDev CLI (`opcodedev` / `opcodedev-cli`)

[![Release](https://img.shields.io/github/v/release/taikoris/opcodedev-cli?style=flat-square&label=release)](https://github.com/taikoris/opcodedev-cli/releases)
[![Node.js](https://img.shields.io/badge/node-%3E%3D22.0.0-brightgreen?style=flat-square)](https://nodejs.org)
[![Protocols](https://img.shields.io/badge/protocols-OpenAI%20%7C%20Anthropic%20%7C%20Gemini%20%7C%20MCP%20%7C%20ACP-blue?style=flat-square)](#key-capabilities)

OpcodeDev CLI (`opcodedev` / `opcodedev-cli`) is a unified agentic coding assistant that lives in your terminal. Connect **OpcodeDev Gateway**, **OpenAI** (Chat Completions & Responses), **Anthropic**, **Google Gemini**, **Felo**, **OpenRouter**, **Groq**, **DeepSeek**, **Ollama**, or any OpenAI/Claude-compatible router with a single setup wizard and work across repositories with sandboxed tools, checkpoints, hooks, skills, MCP servers, and parallel git-worktree swarms.

> This repository hosts public documentation, release installers, issue tracking, plugin & hook guides, devcontainer setup, and changelogs for OpcodeDev CLI.

---

## Install

### Quick Install (Linux / macOS, requires Node.js >= 22)

```bash
curl -fsSL https://raw.githubusercontent.com/taikoris/opcodedev-cli/main/install.sh | bash
```

This installs the `v0.1.0` release bundle to `~/.local/share/opcodedev-cli` and links both `opcodedev` and `opcodedev-cli` into `~/.local/bin`.

### Manual Release Install

Download `opcodedev-cli-v0.1.0.tar.gz` from [GitHub Releases](https://github.com/taikoris/opcodedev-cli/releases):

```bash
mkdir -p ~/.local/share/opcodedev-cli ~/.local/bin
tar -xzf opcodedev-cli-v0.1.0.tar.gz -C ~/.local/share/opcodedev-cli
ln -sf ~/.local/share/opcodedev-cli/dist/bin.js ~/.local/bin/opcodedev
ln -sf ~/.local/share/opcodedev-cli/dist/bin.js ~/.local/bin/opcodedev-cli
opcodedev --help
```

---

## Quick Start

1. Launch interactive TUI mode inside any project:
   ```bash
   opcodedev
   ```
2. Configure your API & SDK inside the TUI using `/setup`, or connect directly from the terminal:
   ```bash
   # Unified router / auto-detection
   opcodedev connect https://openapi.felo.ai <YOUR_API_KEY> claude-sonnet-4

   # OpcodeDev Gateway
   opcodedev login <OPCODEDEV_API_KEY> https://your-gateway.example/v1
   ```
3. Run headless automation or editor integrations:
   ```bash
   opcodedev exec "Audit auth middleware and add unit tests" --auto-lint --auto-test
   opcodedev models
   opcodedev daemon --port 4096
   opcodedev acp
   opcodedev app-server
   ```

---

## Key Capabilities

- **Four Execution Modes (`build` | `plan` | `architect` | `auto`):** Explore read-only in `plan`, edit and verify in `build`, separate planning & editing models in `architect`, or run autonomously in `auto`.
- **Universal Multi-SDK & Auto-Router Support:** Native support for OpenAI Chat Completions (`/v1/chat/completions`), OpenAI Responses (`/v1/responses`), Anthropic Messages (`/v1/messages`), Google Gemini, and automatic per-model protocol routing (`auto`).
- **Fullscreen Dual-Panel TUI:** Independent mouse-wheel and keyboard scrolling across the left conversation timeline and right inspector sidebar (`Session`, `Tasks`, `Files`, `Runtime`), inline diffs, `/setup` wizard, and 5-option permission prompts (`Allow once`, `Allow session`, `Always allow`, `Always allow all`, `Deny`).
- **Repository Map & Project Rules:** Symbol-level repo map indexing plus automatic loading of `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.opcodedev/rules.md`, and `.ccode/rules.md`.
- **Deterministic Hooks, Skills & MCP:** `SessionStart`, `UserPromptSubmit`, `PreToolUse`, `PostToolUse`, and `Stop` hooks (`command`, `http`, `prompt`), `SKILL.md` skills, custom agent profiles, `.mcp.json` servers, and declarative YAML/JSON recipes.
- **Git Checkpoints & Parallel Swarms:** Automatic pre-edit file snapshots with `/undo`, `/diff`, `/commit`, branching JSONL sessions (`/tree`, `/branch`, `/compact`), and isolated git-worktree `/swarm` execution.
- **IDE & Headless Protocols:** Built-in ACP stdio server (`opcodedev acp`), JSON-RPC 2.0 `app-server`, and persistent HTTP+SSE `daemon`.

---

## Extensions, Plugins & Examples

- [Plugins, Skills, Hooks & MCP Guide](./plugins/README.md)
- [Example YAML Recipe](./examples/recipes/security-review.yaml)
- [Example Hooks & MCP Configuration](./examples/hooks/opcodedev-config.example.json)
- [DevContainer Configuration](./.devcontainer/devcontainer.json)

---

## Reporting Bugs & Security

- Open bug reports or feature requests via [GitHub Issues](https://github.com/taikoris/opcodedev-cli/issues).
- Please review [SECURITY.md](./SECURITY.md) before disclosing security vulnerabilities.
- See [CHANGELOG.md](./CHANGELOG.md) for version history and [CONTRIBUTING.md](./CONTRIBUTING.md) to contribute docs, recipes, skills, or plugins.
