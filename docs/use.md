# Use it

Say what you want in plain words; the agent follows the `lit-review` skill. Read every file
it writes, and ask it to fix the file, not to "remember" the fix. One real paper through
these steps, with the files the agents wrote: [the worked example](example/README.md).

## Phase by phase

| Phase | Ask the agent | You get |
|---|---|---|
| 0 | "Fill lit/topic.md with me: ask for my research questions, chapter sections, relevance dimensions and topic codes." | `lit/topic.md` |
| 1 | "Inventory what I already have and update status.md." | `lit/status.md` |
| 2 | "Search for Tier 1 papers with the queries in topic.md. Download what is open access; list the rest in download.md." | `lit/pdfs/`, `lit/download.md`, `lit/references.bib` |
| 3 | "Convert and summarise `<file>` with the full template, and score its relevance." | `lit/converted/`, `lit/summaries/` |
| 4 | "Snowball from `<key>`." | `lit/snowball.md` |
| 5 | "Synthesise section 2.2, then verify it." | `lit/insights/2.2_*.md`, `verification.md` |
| 6 | "Draft section 2.2 in work/ from the insight." | a draft you rewrite |

Relevance scores mean nothing until `topic.md` has its research questions and dimensions:
fill it first. A score is a proposal; read its reasons and set the tier yourself.

## Already have a review?

You do not start over. Run the checks backwards over what you have, cheapest first, and log
each one in `lit/insights/verification.md`:

| Check | Ask the agent | Catches |
|---|---|---|
| 1 | "Check every entry in references.bib against CrossRef." | wrong authors or years, papers that do not exist |
| 2 | "Convert every PDF in lit/pdfs with page markers." | nothing yet: it makes check 3 possible |
| 3 | "List every number and quote in my chapter; grep each in lit/converted and log it." | numbers and quotes the paper never wrote |
| 4 | "Summarise `<file>` with the full template." (the papers your argument rests on) | claims the paper does not support |
| 5 | "Snowball from `<key>`." | recent work you missed |

Do checks 1 to 3 first, on every reference and every number; check 1 today if any of your
references came from NotebookLM, ChatGPT or a deep-research tool. Fix what a check shows is
wrong, and rewrite any paragraph a model drafted before you submit. A reference with no DOI
(a book, an old preprint) is checked by title and authors in CrossRef or Google Scholar.
After fixing a mismatch, check again every claim that cites it.

## Check it yourself

```bash
uv run .claude/skills/lit-review/scripts/check_numbers.py lit/summaries/<key>.md lit/converted/<file>.md
                                                       # every number: in the paper? on the cited page?
grep -n "41.6" lit/converted/*.md                      # is the number really in the paper?
grep -n "<!-- page\|41.6" lit/converted/he2025*.md | grep -B1 41.6   # on which page?
grep -c "McCabe" lit/converted/*sjoberg2023*.md         # 0: the claim is not in the source
uv run .claude/skills/lit-review/scripts/check_insight.py lit/insights/2.2_*.md
                                                       # an insight: pages, numbers, keys, consensus
grep -ohE '`[a-z]+[0-9]{4}[a-z]+`' lit/insights/2.2_*.md | sort -u   # keys an insight uses
ls lit/summaries/                                       # does each key have a summary?
```

DOI lookup: ask the agent to "check every entry in references.bib against CrossRef", or
paste the DOI into <https://doi.org> and compare the authors.

An agent's "not found" is a claim to check like any other. In our tests a free model
searched CrossRef by keywords instead of looking up the DOI, found nothing, and reported
that a real paper "does not exist"; the same model, in another run, got every number right
and still invented a "checked on" date no tool had produced.

## Without an agent

The method does not depend on any agent. The templates are in
`.claude/skills/lit-review/templates/`: fill them by hand or with any chat model, keep the
same files, and run the same checks.
