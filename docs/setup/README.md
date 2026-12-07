# Set up

About 15 minutes, once per thesis repository.

## 1. Install the tools

- [Node.js](https://nodejs.org/) 18 or later, for the PDF converter (anydoc)
- [uv](https://docs.astral.sh/uv/), which runs the paper-search MCP server and the
  page-marked converter script
- one coding agent: [Claude Code](https://docs.claude.com/en/docs/claude-code),
  [Codex](https://developers.openai.com/codex), [Antigravity CLI](https://antigravity.google/)
  (`agy`), [opencode](https://opencode.ai/), [pi](https://pi.dev/), or a DeepSeek harness.
  Which one, free or paid: [routes.md](routes.md).

## 2. Copy the starter into your thesis repository

Copy `lit/`, `work/`, `.claude/`, `AGENTS.md`, `CLAUDE.md` and `.mcp.json`. If you already
have an `AGENTS.md` or `CLAUDE.md`, append these to it.

Every agent gets the same rules from `AGENTS.md`, and `AGENTS.md` sends it to the workflow
in `.claude/skills/lit-review/SKILL.md`.

## 3. Connect paper-search MCP

MCP is a standard way to plug outside services into an agent.
[paper-search MCP](https://github.com/openags/paper-search-mcp) lets the agent search
Semantic Scholar, arXiv, CrossRef and other databases, download open-access PDFs and look
up DOIs. Open a terminal in your repository and connect it for your agent:

| Agent | Reads | Connect paper-search MCP |
|---|---|---|
| Claude Code (`claude`) | `CLAUDE.md`, which imports `AGENTS.md` | already in `.mcp.json`: approve it on first run; `/mcp` shows it |
| Codex (`codex`) | `AGENTS.md` | `codex mcp add paper_search_server -- uvx --with "mcp<2" paper-search-mcp` |
| opencode | `AGENTS.md`, and the skill in `.claude/skills/` | `opencode mcp add paper_search_server -- uvx --with "mcp<2" paper-search-mcp` (writes `opencode.json`; let opencode write it, its format changed in opencode 2), then `opencode mcp list` |
| Antigravity CLI (`agy`) | `AGENTS.md` | `.agents/mcp_config.json` with the same `mcpServers` entry as `.mcp.json` (`agy mcp list` shows only global servers, not this file) |
| pi | `AGENTS.md` | `pi mcp add paper_search_server -l -- uvx --with "mcp<2" paper-search-mcp` (writes `.pi/mcp.json`; start `pi` once and trust the project, then `pi mcp list`). Free and local models: [pi/](pi/README.md) |
| DeepSeek harnesses (Deep Code, Reasonix, Whale, ...) | `AGENTS.md` in most | their own MCP config, same command |

The `--with "mcp<2"` pin is needed since MCP's Python SDK 2.x (December 2026):
paper-search-mcp does not start without it. Drop it once the package is updated.

The workflow keeps the agent off Google Scholar, which blocks automated searches; use it
yourself, in a browser.

Optional keys, set in the environment before you start the agent:

- `SEMANTIC_SCHOLAR_API_KEY`: a free [Semantic Scholar key](https://www.semanticscholar.org/product/api)
  avoids its shared rate limit.
- `OPENALEX_API_KEY`: a free key from [openalex.org](https://openalex.org) adds OpenAlex;
  without one, everyone on your network shares a small daily budget.

## 4. Check your setup

From the starter, before the first real task and again after copying the files:

```bash
bash tests/check_setup.sh                 # no model needed: tools, files, paper-search MCP
bash tests/agent_test.sh <agent> [model]  # five real tasks with your agent, checked by grep
```

`agent_test.sh` asks your agent to quote the rules, look up a DOI through paper-search MCP,
summarise an open arXiv paper, fix a summary with three planted errors, and score a paper's
relevance against a filled-in topic file. It then checks the files itself: the CrossRef
record, page markers, page citations, every number against the paper, dates the agent could
not have checked. `TESTS="t1 t2"` gives a quick run. Run it from a plain terminal.
Details and every result so far: [tests/README.md](../../tests/README.md).

Then ask your agent "Which rules do you follow for lit/?" and check that it names
`AGENTS.md` and the `lit-review` skill.

## 5. Start

Ask: "Fill lit/topic.md with me: ask for my research questions, chapter sections, relevance
dimensions and topic codes." Then follow [the phases](../use.md).
