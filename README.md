# Literature review starter

A folder layout, templates and an agent workflow for the literature review chapter of
your thesis. Every step leaves a file you can open, search and check:

| Instead of | You work with | You check it by |
|---|---|---|
| the PDF | converted text in `lit/converted/` | grep for the quote |
| the full paper | a one-page summary in `lit/summaries/` | page numbers on every finding |
| all the summaries | one insight per chapter section in `lit/insights/` | a row per claim in `verification.md` |

To see what this looks like on a real paper, step by step, from `topic.md` to a verified
draft with its log, read [the worked example](docs/example/README.md).

The method behind it is explained in [the slides](docs/slides/README.md), a 25-minute talk
for thesis students (PDF).

[![Cover of the slides](docs/slides/cover.png)](docs/slides/agent-assisted-literature-review.pdf)

## Your responsibility

You are responsible for every claim and every reference in your thesis, whatever wrote the
first draft. Conferences and publishers require a declaration of AI use (IEEE: in the
acknowledgments, naming the system, the sections and the level of use; ACM: full
disclosure). Read your Tier 1 papers yourself and rewrite every paragraph.

## What you need

- [Node.js](https://nodejs.org/) 18 or later, for the PDF converter (anydoc)
- [uv](https://docs.astral.sh/uv/), which runs the paper-search MCP server and the page-marked converter script
- one coding agent that runs the workflow: [Claude Code](https://docs.claude.com/en/docs/claude-code),
  [Codex](https://developers.openai.com/codex), [Antigravity CLI](https://antigravity.google/) (`agy`),
  [opencode](https://opencode.ai/), [pi](https://pi.dev/), or a DeepSeek harness. Pick
  one you can reach: Codex runs on a free ChatGPT account, with usage limits; agy
  needs Google AI Plus or higher; Claude Code needs a Claude Pro plan or higher, or an
  API key; opencode has free models of its own, and opencode and pi take keys from many
  providers, DeepSeek included.

No budget? Three free routes, all rate-limited and all liable to change:

- opencode itself, with its free models: `opencode run -m opencode/deepseek-v4.1-flash-free`
  worked on 2026-12-07 with no login. These models are free only inside opencode ("Free-tier
  chat models require OpenCode"); from pi or another agent they need credit or an OpenCode
  Go plan. They have a daily request limit, and some keep what you send: DeepSeek V4.1 Flash
  Free says it does not train on your data. See [Zen](https://opencode.ai/docs/zen).
- A free [NVIDIA build](https://build.nvidia.com) key, in pi (section "pi with a free model").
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
up DOIs. The workflow keeps the agent off Google Scholar, which blocks automated searches;
use it yourself, in a browser. If Semantic Scholar's shared rate limit slows your searches,
OpenAlex is a good addition: get a free API key at openalex.org (without one, everyone on
your network shares a small daily budget) and set `OPENALEX_API_KEY` before starting the agent.

## Toolkit

What the starter gives you:

| Part | Where | What it does |
|---|---|---|
| Rules | `AGENTS.md` (and `CLAUDE.md`, which imports it) | what every agent must do in `lit/`: convert before reading, cite pages, check every reference in CrossRef, log every claim in `verification.md` |
| Workflow | `.claude/skills/lit-review/SKILL.md` | the phases, from inventory to a drafted section, and the files each one writes |
| Templates | `.claude/skills/lit-review/templates/` | summaries (full, partial, skim), insight, verification, status, snowball and download formats, usable by hand too |
| Converter | `.claude/skills/lit-review/scripts/convert_pdf.py` | PDF to Markdown with `<!-- page N -->` markers, through anydoc |
| Number check | `.claude/skills/lit-review/scripts/check_numbers.py` | every number in a summary against the paper: not found, wrong page, or rounded |
| Paper search | `.mcp.json` (paper-search MCP) | CrossRef, Semantic Scholar, arXiv and other lookups from inside the agent |
| Workspace | `lit/`, `work/` | `topic.md`, `status.md`, `references.bib`, and folders for PDFs, converted text, summaries and insights |
| Tests | `tests/` | `check_setup.sh` (no model) and `agent_test.sh` (four real tasks, checked by grep) |

Which agent and model: the workflow is the same in all of them; the model decides how
much you must check. What we ran on 2026-12-07 (details, times and tokens in
[tests/README.md](tests/README.md)):

| Route | Agent | Model | Cost | Tests passed |
|---|---|---|---|---|
| Free account | Codex | default | free ChatGPT account, usage limits; more on paid plans | 2 of 3; T3 and T4 passed once it checked its own numbers |
| Paid plan | agy | default (Gemini 4 Hydrogen High) | Google AI Plus or higher | 3 of 3 |
| Paid plan | Claude Code | default | Claude Pro or higher, or an API key | 3 of 3 |
| Free, no key | opencode | `opencode/deepseek-v4.1-flash-free` | free inside opencode, daily limit | 3 of 3 |
| Free key | pi | `nvidia/thinkingmachines/inkling-2-small` | free NVIDIA key | 3 of 3 |
| Free key | pi | `openrouter/nvidia/nemotron-3-ultra-550b-a55b:free` | free OpenRouter account | 1 of 3 |
| Local | pi + llama.cpp | Inkling 2 Mini, 16k context | free, slow, nothing leaves your machine | 1 of 3 |
| Local | pi + llama.cpp | Ternary Bonsai 2.5 27B, 32k context | free, slow, nothing leaves your machine | 2 of 3 |

Start with an account you already have: a free ChatGPT account is enough for
Codex, and opencode's free DeepSeek needs no account at all. Free quotas run out
mid-task; a paid plan buys more of the same, not a different method. On any free or local model, run the tests before trusting it, and
again when you change models: the same free model passed the DOI test in one run and
failed it in the next.

## Set up

1. Copy `lit/`, `work/`, `.claude/`, `AGENTS.md`, `CLAUDE.md` and `.mcp.json` into your
   thesis repository. If you already have an `AGENTS.md` or `CLAUDE.md`, append these to it.
2. Open a terminal in the repository, start your agent and connect paper-search MCP:

   | Agent | Reads | Connect paper-search MCP |
   |---|---|---|
   | Claude Code (`claude`) | `CLAUDE.md`, which imports `AGENTS.md` | already in `.mcp.json`: approve it on first run; `/mcp` shows it |
   | Codex (`codex`) | `AGENTS.md` | `codex mcp add paper_search_server -- uvx --with "mcp<2" paper-search-mcp` |
   | opencode | `AGENTS.md`, and the skill in `.claude/skills/` | `opencode mcp add paper_search_server -- uvx --with "mcp<2" paper-search-mcp` (writes `opencode.json`; its format changed in opencode 2, so let opencode write it), then `opencode mcp list` |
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

## pi with a local model

A model on your own machine costs nothing and sends nothing out, but a laptop model is
slower and holds far less text at once (its context window) than an online one. Treat it
as an experiment, and run the tests before trusting it. Tested on 2026-12-07 on a Mac mini
M4 with 16 GB:

1. Install llama.cpp (`brew install llama.cpp`) and download a GGUF model that fits in
   about two thirds of your memory; `tests/README.md` lists the ones we tried.
2. Start the server with a context window as large as memory allows (`-c`), for example:
   `llama-server -m <model>.gguf --jinja -ngl 99 -c 32768 --cache-type-k q8_0 --cache-type-v q8_0 -np 1 --port 8080 --alias local-model`
   `--jinja` is what makes tool calls work. On a Mac, a model over about 9 GB may need
   more GPU memory than macOS allows by default: `sudo sysctl iogpu.wired_limit_mb=12288`
   (for 16 GB; it resets at reboot).
3. Tell pi about it in `~/.pi/agent/models.json`, with the same context size:

   ```json
   {"providers": {"local": {"baseUrl": "http://127.0.0.1:8080/v1", "api": "openai-completions",
     "apiKey": "local", "compat": {"supportsDeveloperRole": false, "maxTokensField": "max_tokens"},
     "models": [{"id": "local-model", "reasoning": true, "input": ["text"],
                 "contextWindow": 32768, "maxTokens": 8192}]}}}
   ```

4. Make pi compact later. pi starts compressing the conversation when fewer than 16,384
   tokens are free and then keeps the last 20,000: on a 32k window that is compression at
   half the window, again and again. In `~/.pi/agent/settings.json`:

   ```json
   {"compaction": {"modelOverrides": {"local/local-model": {"reserveTokens": 8192, "keepRecentTokens": 8000}}}}
   ```

5. Check it with `pi --list-models local`, then
   `AGENT_TIMEOUT=3600 bash tests/agent_test.sh pi local/local-model` (a local model needs
   far more than the default 15 minutes per task).

A 19-page paper is about 30,000 tokens. With a 16k window, summarising it failed: the
agent read too much of the file at once and pi stopped without an error. If an answer
comes back empty, look at the server's log for "exceeds the available context size".

## Check your setup

Before the first real task, and again after copying the files into your thesis repository:

```bash
bash tests/check_setup.sh                 # no model needed: tools, files, paper-search MCP
bash tests/agent_test.sh <agent> [model]  # four real tasks with your agent, checked by grep
```

`agent_test.sh` asks your agent to quote the rules, look up a DOI through paper-search MCP,
convert and summarise an open arXiv paper, and verify a summary with three planted errors.
It then checks the answers and files itself:
the CrossRef record, page markers, page citations, every number in the summary against the
paper, and dates the agent could not have checked. `TESTS="t1 t2"` gives a quick run
without the summary. Run it from a plain terminal. Details and the results for the agents
and models tested so far: [tests/README.md](tests/README.md).

The tests show what reading your own files is for. On 2026-12-07 a free model got every
number and page right, and still invented research questions and a "checked on" date that
no tool had produced. In another run the same model searched CrossRef by keywords instead
of looking up the DOI, found nothing, and reported that a real paper "does not exist".
An agent's "not found" is a claim to check, like any other.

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
One real paper through these steps, with the files the agents wrote: [docs/example](docs/example/README.md).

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
uv run .claude/skills/lit-review/scripts/check_numbers.py lit/summaries/<key>.md lit/converted/<file>.md
                                                       # every number: in the paper? on the cited page?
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
