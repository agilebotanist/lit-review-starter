# Literature review starter

A folder layout, templates and an agent workflow for the literature review chapter of
your thesis. Every step leaves a file you can open, search and check:

| Instead of | You work with | You check it by |
|---|---|---|
| the PDF | converted text in `lit/converted/` | grep for the quote |
| the full paper | a one-page summary in `lit/summaries/` | page numbers on every finding |
| all the summaries | one insight per chapter section in `lit/insights/` | a row per claim in `verification.md` |

The method is explained in [the slides](docs/slides/README.md), a 25-minute talk for thesis
students (PDF), and shown step by step on one real paper in
[the worked example](docs/example/README.md).

[![Cover of the slides](docs/slides/cover.png)](docs/slides/agent-assisted-literature-review.pdf)

## Your responsibility

You are responsible for every claim and every reference in your thesis, whatever wrote the
first draft. Conferences and publishers require a declaration of AI use (IEEE: in the
acknowledgments, naming the system, the sections and the level of use; ACM: full
disclosure). Read your Tier 1 papers yourself and rewrite every paragraph.

## Quick start

1. Install [Node.js](https://nodejs.org/) 18 or later, [uv](https://docs.astral.sh/uv/) and
   one coding agent. Our picks for December 2026: Claude Code with Opus 5.5 to write, a
   second vendor to review; the best cheap model was Qwen4 35B-A3B with
   [pi](docs/setup/pi/README.md) on $10 of OpenRouter credit
   (`openrouter/qwen/qwen4-35b-a3b`, about a cent a paper); free, Codex on a ChatGPT
   account. Details and evidence: [which agent and model](docs/setup/routes.md#our-picks-as-of-december-2026).
2. Copy `lit/`, `work/`, `.claude/`, `AGENTS.md`, `CLAUDE.md` and `.mcp.json` into your
   thesis repository.
3. Connect paper-search MCP for your agent: one line, in [Set up](docs/setup/README.md#3-connect-paper-search-mcp).
4. Check your setup from the starter: `bash tests/check_setup.sh`, then
   `bash tests/agent_test.sh <agent> [model]`.
5. Ask your agent: "Fill lit/topic.md with me", then follow [the phases](docs/use.md).

## Documentation

| You want to | Read |
|---|---|
| set up the starter in your thesis repository, step by step | [docs/setup/](docs/setup/README.md) |
| choose an agent and model: what passed, free limits, what a review costs | [docs/setup/routes.md](docs/setup/routes.md) |
| run pi with a free key or a model on your own machine | [docs/setup/pi/](docs/setup/pi/README.md) |
| work phase by phase, audit a review you already have, check claims yourself | [docs/use.md](docs/use.md) |
| see every step on a real paper, and how the agents did | [docs/example/](docs/example/README.md) |
| test an agent and model before trusting it | [tests/README.md](tests/README.md) |

## What is in the starter

| Part | Where | What it does |
|---|---|---|
| Rules | `AGENTS.md` (and `CLAUDE.md`, which imports it) | what every agent must do in `lit/`: convert before reading, cite pages, check every reference in CrossRef, log every claim in `verification.md` |
| Workflow | `.claude/skills/lit-review/SKILL.md` | the phases, from inventory to a drafted section, and the files each one writes |
| Templates | `.claude/skills/lit-review/templates/` | summaries (full, partial, skim), insight, verification, status, snowball and download formats, usable by hand too |
| Converter | `.claude/skills/lit-review/scripts/convert_pdf.py` | PDF to Markdown with `<!-- page N -->` markers, through anydoc |
| Number check | `.claude/skills/lit-review/scripts/check_numbers.py` | every number in a summary against the paper: not found, wrong page, or rounded |
| Paper search | `.mcp.json` (paper-search MCP) | CrossRef, Semantic Scholar, arXiv and other lookups from inside the agent |
| Workspace | `lit/`, `work/` | `topic.md`, `status.md`, `references.bib`, and folders for PDFs, converted text, summaries and insights |
| Tests | `tests/` | `check_setup.sh` (no model) and `agent_test.sh` (five real tasks, checked by grep) |

The method does not depend on any agent: fill the templates by hand or with any chat model,
keep the same files, and run the same checks.
