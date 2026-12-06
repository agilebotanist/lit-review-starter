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
- [Claude Code](https://docs.claude.com/en/docs/claude-code), the agent that runs the workflow

MCP is a standard way to plug outside services into an agent. Here,
[paper-search MCP](https://github.com/openags/paper-search-mcp) lets the agent search
Semantic Scholar, arXiv, CrossRef and other databases, download open-access PDFs and look
up DOIs. It is configured in `.mcp.json` and starts on its own.

## Set up

1. Copy `lit/`, `work/`, `.claude/`, `.mcp.json` and `CLAUDE.md` into your thesis
   repository. If you already have a `CLAUDE.md`, append this one to it.
2. Open a terminal in the repository and run `claude`. Approve the `paper_search_server`
   when asked; `/mcp` shows whether it is connected.
3. Optional: a free [Semantic Scholar API key](https://www.semanticscholar.org/product/api)
   in the environment variable `SEMANTIC_SCHOLAR_API_KEY` avoids rate limits.

## Use it, phase by phase

Say what you want in plain words; the agent loads the `lit-review` skill on its own.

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

The method does not depend on Claude Code. The templates are in
`.claude/skills/lit-review/templates/`: fill them by hand or with any chat model, keep the
same files, and run the same checks.

## Your responsibility

You are responsible for every claim and every reference in your thesis, whatever wrote the
first draft. Conferences and publishers require a declaration of AI use (IEEE: in the
acknowledgments, naming the system, the sections and the level of use; ACM: full
disclosure). Read your Tier 1 papers yourself and rewrite every paragraph.
