# OpcodeDev CLI Extensibility: Skills, Agents, Hooks & MCP

OpcodeDev CLI supports modular workspace and user-level extensions compatible with `.opcodedev/`, `.opcode/`, `.ccode/`, and `.claude/` conventions.

## Directory Layout

```text
your-project/
├── AGENTS.md                 # Project-wide instructions
├── .mcp.json                 # Workspace MCP servers
└── .opcodedev/
    ├── config.json           # Project overrides & lifecycle hooks
    ├── rules.md              # Project-specific coding conventions
    ├── mcp.json              # Scoped MCP servers
    ├── skills/
    │   └── my-skill/
    │       └── SKILL.md      # Reusable skill with YAML frontmatter
    └── agents/
        └── reviewer.md       # Custom subagent profile
```

User-wide defaults live under `~/.opcodedev/` (or `$OPCODEDEV_HOME`).

---

## Skills (`SKILL.md`)

Create `.opcodedev/skills/<skill-name>/SKILL.md` (or global `~/.opcodedev/skills/<skill-name>/SKILL.md`):

```markdown
---
name: api-reviewer
description: Review REST and GraphQL handlers for auth, validation, and rate limits.
---

Inspect modified API routes and verify:
1. Authentication & authorization checks run before data access.
2. Input schemas reject malformed payloads with 4xx errors.
3. No secrets or stack traces leak in responses.
```

Inspect loaded skills inside the CLI with `/skills`.

---

## Custom Subagent Profiles (`.opcodedev/agents/*.md`)

Define specialized subagents callable via `spawn_subagent` or `/swarm`:

```markdown
---
name: test-writer
description: Focused unit test author
mode: build
---

Write minimal, deterministic tests matching the repository's existing test runner.
```

---

## Lifecycle Hooks

Configure deterministic hooks in `~/.opcodedev/config.json` or `.opcodedev/config.json`:

- Events: `SessionStart`, `UserPromptSubmit`, `PreToolUse`, `PostToolUse`, `Stop`
- Types: `command` (exit code `2` blocks execution), `http`, `prompt`

See [examples/hooks/opcodedev-config.example.json](../examples/hooks/opcodedev-config.example.json) for a full configuration sample.

---

## MCP Servers (`.mcp.json` / `.opcodedev/mcp.json`)

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "."]
    }
  }
}
```

Inspect active servers and discovered tools inside the CLI using `/mcp`.
