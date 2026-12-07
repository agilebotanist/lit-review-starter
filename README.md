# Literature review starter

A folder layout, templates and an agent workflow for the literature review chapter of
your thesis. Every step leaves a file you can open, search and check:

| Instead of | You work with | You check it by |
|---|---|---|
| the PDF | converted text in `lit/converted/` | grep for the quote |
| the full paper | a one-page summary in `lit/summaries/` | page numbers on every finding |
| all the summaries | one insight per chapter section in `lit/insights/` | a row per claim in `verification.md` |

## What you need

- [Node.js](https://nodejs.org/) 18 or later, for the PDF converter (anydoc)
- [uv](https://docs.astral.sh/uv/), which runs the paper-search MCP server and the page-marked converter script
- one coding agent that runs the workflow: [Claude Code](https://docs.claude.com/en/docs/claude-code),
  [Codex](https://developers.openai.com/codex), [Antigravity CLI](https://antigravity.google/) (`agy`),
  [opencode](https://opencode.ai/), [pi](https://pi.dev/), or a DeepSeek harness. Pick
  one whose model you can pay for and reach: Claude Code needs a Claude plan or API key,
  Codex a ChatGPT plan or OpenAI key; opencode and pi take keys from many providers,
  DeepSeek included.

No budget? Two free routes, both rate-limited and both liable to change:

- opencode with its OpenCode Zen provider, which offers some models free, among them
  DeepSeek V4 Flash (`deepseek-v4-flash-free`), "for a limited time"; sign-up asks for
  billing details. See [Zen](https://opencode.ai/docs/zen).
- A free [OpenRouter](https://openrouter.ai/) account and its `:free` models, in opencode
  or pi. The free list changes often (on 2026-12-07: NVIDIA Nemotron, Google Gemma and
  others, no Qwen or DeepSeek). Expect about 20 requests a minute and 50 a day, and one
  paper converted and summarised can take dozens.

Free providers may log or train on what you send: keep unpublished results and your
supervisor's comments out of it. A weaker model makes more mistakes, so the checks below
matter more, not less.

MCP is a standard way to plug outside services into an agent. Here,
[paper-search MCP](https://github.com/openags/paper-search-mcp) lets the agent search
Semantic Scholar, arXiv, CrossRef and other databases, download open-access PDFs and look
up DOIs.

## Set up

1. Copy `lit/`, `work/`, `.claude/`, `AGENTS.md`, `CLAUDE.md` and `.mcp.json` into your
   thesis repository. If you already have an `AGENTS.md` or `CLAUDE.md`, append these to it.
2. Open a terminal in the repository, start your agent and connect paper-search MCP:

   | Agent | Reads | Connect paper-search MCP |
   |---|---|---|
   | Claude Code (`claude`) | `CLAUDE.md`, which imports `AGENTS.md` | already in `.mcp.json`: approve it on first run; `/mcp` shows it |
   | Codex (`codex`) | `AGENTS.md` | `codex mcp add paper_search_server -- uvx --with "mcp<2" paper-search-mcp` |
   | opencode | `AGENTS.md`, and the skill in `.claude/skills/` | in `opencode.json`: `"mcp": {"paper_search_server": {"type": "local", "command": ["uvx", "--with", "mcp<2", "paper-search-mcp"]}}` (check the [MCP docs](https://opencode.ai/docs/mcp-servers) for your version) |
   | Antigravity CLI (`agy`) | `AGENTS.md` | `.agents/mcp_config.json` with the same `mcpServers` entry as `.mcp.json` (`agy mcp list` shows only global servers, not this file) |
   | pi | `AGENTS.md` | `pi mcp add paper_search_server -l -- uvx --with "mcp<2" paper-search-mcp` (writes `.pi/mcp.json`; start `pi` once and trust the project, then `pi mcp list` shows it) |
   | DeepSeek harnesses (Deep Code, Reasonix, Whale, ...) | `AGENTS.md` in most | their own MCP config, same command |

   The `--with "mcp<2"` pin is needed since MCP's Python SDK 2.x (December 2026):
   paper-search-mcp does not start without it. Drop it once the package is updated.

   Every agent gets the same rules from `AGENTS.md`, and `AGENTS.md` sends it to the
   workflow in `.claude/skills/lit-review/SKILL.md`. Check that it did: ask "Which rules
   do you follow for lit/?" before the first task.
3. Optional: a free [Semantic Scholar API key](https://www.semanticscholar.org/product/api)
   in the environment variable `SEMANTIC_SCHOLAR_API_KEY` avoids rate limits.

## pi with a free model

[pi](https://pi.dev/) is a small open-source agent that works with many model providers.
Tested on 2026-12-07 with pi 1.8 and a free NVIDIA key:

1. Install it, or run it through `npx` without installing:
   `npm install -g @earendil-works/pi-coding-agent`
2. Get a free key, no card needed:
   - NVIDIA: sign in at [build.nvidia.com](https://build.nvidia.com), open any model,
     **Get API Key**. About 40 requests a minute.
   - OpenRouter: [openrouter.ai/keys](https://openrouter.ai/keys). Use models whose id ends
     in `:free`; about 50 requests a day.
3. Save the key in pi, not in a file in your repository:
   `pi auth login nvidia --api-key` (or `openrouter`)
4. Pick a model: `pi --list-models nvidia` or `pi --list-models openrouter`. Neither
   offered a free Qwen or DeepSeek model on 2026-12-07; `tests/README.md` lists the
   models that passed the tests.
5. Connect paper-search MCP (table above), start `pi --model <provider/model>` in your
   repository and trust it when asked.

## Check your setup

Before the first real task, and again after copying the files into your thesis repository:

```bash
bash tests/check_setup.sh                 # no model needed: tools, files, paper-search MCP
bash tests/agent_test.sh <agent> [model]  # three real tasks with your agent, checked by grep
```

`agent_test.sh` asks your agent to quote the rules, look up a DOI through paper-search MCP,
and convert and summarise an open arXiv paper. It then checks the answers and files itself:
the CrossRef record, page markers, page citations, every number in the summary against the
paper, and dates the agent could not have checked. `TESTS="t1 t2"` gives a quick run
without the summary. Run it from a plain terminal. Details and the results for the agents
and models tested so far: [tests/README.md](tests/README.md).

The tests show what reading your own files is for. On 2026-12-07 a free model got every
number and page right, and still invented research questions and a "checked on" date that
no tool had produced.

## Use it, phase by phase

Say what you want in plain words; the agent follows the `lit-review` skill.

| Phase | Ask the agent | You get |
|---|---|---|
| 0 | "Fill lit/topic.md with me: ask for my research questions, chapter sections and topic codes." | `lit/topic.md` |
| 1 | "Inventory what I already have and update status.md." | `lit/status.md` |
| 2 | "Search for Tier 1 papers with the queries in topic.md. Download what is open access; list the rest in download.md." | `lit/pdfs/`, `lit/download.md` |
| 3 | "Convert and summarise `<file>` with the full template." | `lit/converted/`, `lit/summaries/` |
| 4 | "Snowball from `<key>`." | `lit/snowball.md` |
| 5 | "Synthesise section 2.2, then verify it." | `lit/insights/2.2_*.md`, `verification.md` |
| 6 | "Draft section 2.2 in work/ from the insight." | a draft you rewrite |

Read every file it writes. Ask it to fix the file, not to "remember" the fix.

## Already have a review?

You do not start over. Run the checks backwards over what you have, cheapest first, and
log each one in `lit/insights/verification.md`:

| Step | Ask the agent | Catches |
|---|---|---|
| 1 | "Check every entry in references.bib against CrossRef." | wrong authors or years, papers that do not exist |
| 2 | "Convert every PDF in lit/pdfs with page markers." | nothing yet: it makes step 3 possible |
| 3 | "List every number and quote in my chapter; grep each in lit/converted and log it." | numbers and quotes the paper never wrote |
| 4 | "Summarise `<file>` with the full template." (the papers your argument rests on) | claims the paper does not support |
| 5 | "Snowball from `<key>`." | recent work you missed |

Do steps 1 to 3 first, on every reference and every number; step 1 today if any of your
references came from NotebookLM, ChatGPT or a deep-research tool. Fix what a check shows
is wrong, and rewrite any paragraph a model drafted before you submit.
A reference with no DOI (a book, an old preprint) is checked by title and authors in
CrossRef or Google Scholar. After fixing a mismatch, check again every claim that cites it.

## Check it yourself

```bash
grep -n "41.6" lit/converted/*.md                      # is the number really in the paper?
grep -n "<!-- page\|41.6" lit/converted/he2025*.md | grep -B1 41.6   # on which page?
grep -c "McCabe" lit/converted/*sjoberg2023*.md         # 0: the claim is not in the source
grep -ohE '`[a-z]+[0-9]{4}[a-z]+`' lit/insights/2.2_*.md | sort -u   # keys an insight uses
ls lit/summaries/                                       # does each key have a summary?
```

DOI lookup: ask the agent to "check every entry in references.bib against CrossRef", or
paste the DOI into <https://doi.org> and compare the authors.

## Without an agent

The method does not depend on any agent. The templates are in
`.claude/skills/lit-review/templates/`: fill them by hand or with any chat model, keep the
same files, and run the same checks.

## Your responsibility

You are responsible for every claim and every reference in your thesis, whatever wrote the
first draft. Conferences and publishers require a declaration of AI use (IEEE: in the
acknowledgments, naming the system, the sections and the level of use; ACM: full
disclosure). Read your Tier 1 papers yourself and rewrite every paragraph.
