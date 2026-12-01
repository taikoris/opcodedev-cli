# Contributing to `taikoris/opcodedev-cli`

Thank you for helping improve **OpcodeDev CLI**!

While the core compiled CLI runtime is distributed as a proprietary release package, community contributions are warmly welcomed in this repository for:

- **Bug Reports & Diagnostics:** Reproduce TUI, provider, hook, MCP, or protocol issues with clear terminal/OS details using our [issue templates](./.github/ISSUE_TEMPLATE).
- **Plugins, Skills & Agent Profiles:** Share reusable `SKILL.md` workflows, custom subagent profiles, and `.mcp.json` configurations documented in [plugins/README.md](./plugins/README.md).
- **Recipes & Hook Examples:** Contribute helpful YAML/JSON recipes in `examples/recipes/` or deterministic verification hooks in `examples/hooks/`.
- **Documentation & DevContainer Improvements:** Clarify setup instructions, provider guides, or container tooling.

## Submitting a Pull Request

1. Fork `taikoris/opcodedev-cli` and create a descriptive branch (e.g., `docs/add-recipe-example`).
2. Keep examples free of real API keys, tokens, or credentials.
3. Verify any JSON/YAML examples validate cleanly and test shell commands against `opcodedev`.
4. Open a Pull Request describing the change and why it helps users.
