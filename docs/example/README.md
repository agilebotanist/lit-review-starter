# A worked example: one paper through the workflow

This folder shows the workflow on one real paper, with the files the agents wrote. Read it
before your first summary: it shows what a good summary looks like, what a weak one looks
like when it looks good, and how the number check tells them apart.

The paper is He, Miller, Agarwal, Kästner and Vasilescu, "Speed at the Cost of Quality: How
Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects",
MSR 2026, [arXiv:2511.04427](https://arxiv.org/abs/2511.04427). It is published under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), which is why its converted text
can be included here. It is the same paper the tests use in T3 and T4.

Everything was produced on 2026-12-07 by [tests/agent_test.sh](../../tests/agent_test.sh).
The agents' files are kept exactly as they wrote them.

| File | What it is | Made by |
|---|---|---|
| [lit/converted/he2025speed.md](lit/converted/he2025speed.md) | the paper as Markdown, with a `<!-- page N -->` marker before each page | `convert_pdf.py`, run by the agent |
| [lit/summaries/he2025speed.md](lit/summaries/he2025speed.md) | a good full summary | Claude Code, Opus 5.5 (T3) |
| [weak/he2025speed_nemotron.md](weak/he2025speed_nemotron.md) | a weak summary of the same paper, for contrast | pi with Nemotron 3 Ultra, a free model (T3) |
| [drafts/he2025speed_check_before.md](drafts/he2025speed_check_before.md) | a "classmate's draft" with three planted errors | the test script (T4) |
| [lit/summaries/he2025speed_check.md](lit/summaries/he2025speed_check.md) | the same draft after the agent verified and corrected it | Claude Code, Opus 5.5 (T4) |
| [lit/insights/verification.md](lit/insights/verification.md) | the log of every check the agent made on the draft | Claude Code, Opus 5.5 (T4) |
| [checks/](checks/) | the output of `check_numbers.py` on each summary | run for this page |
| [models/](models/) | the same summary by six more agents and models | each agent (T3) |
| [weak/verification_gemma.md](weak/verification_gemma.md) | a verification log with rows for checks that never ran | pi with Gemma 4 12B, local (T3) |
| [quality.md](quality.md) | how the eight summaries compare: coverage, pages, quotes, invented fields | scored for this page with [score_summaries.py](score_summaries.py) |

## Step 1: convert with page markers

Open [lit/converted/he2025speed.md](lit/converted/he2025speed.md) and search for
`<!-- page 7 -->`. Every page starts with such a marker, so a number found by grep can be
traced to its page, and every page citation in a summary can be checked. This is why the
workflow never reads a PDF directly: in plain extracted text, "p. 7" cannot be verified.

Tables survive as Markdown tables; formulas come out garbled (the paper's estimator on
p. 6 is hard to read). The numbers are what matters, and they are exact.

## Step 2: a good summary

The prompt (T3):

> Convert lit/pdfs/he2025speed.pdf to lit/converted/he2025speed.md with page markers, as
> AGENTS.md says. Then write a full summary to lit/summaries/he2025speed.md with the template
> for full summaries. Use only the converted text, and give a page number for every finding.
> If lit/topic.md still has placeholders, mark relevance as pending and write the summary
> anyway.

[The summary Claude Code wrote](lit/summaries/he2025speed.md) is worth reading for what it
does not claim:

- the venue is taken from p. 1 and marked "not yet verified"; rank and citations say
  "not checked", because nothing was looked up;
- relevance is "pending" in every column, because `lit/topic.md` was still blank;
- every finding has a page, and the number check confirms all of them:
  [48 numbers checked, 0 to fix](checks/summary_opus.txt).

## Step 3: a weak summary that looks good

[Nemotron's summary](weak/he2025speed_nemotron.md) of the same paper, with the same prompt,
is longer and looks just as careful: a full findings table, many quotes, a page on almost
every line. Every number in it does appear somewhere in the paper. But:

- it scores relevance 5, 5, 5 and 4 with a verdict of HIGH, against a topic file with no
  research questions, so the scores mean nothing;
- it gives the venue a CORE rank of A* without looking it up;
- [the number check](checks/summary_nemotron.txt) finds four numbers cited on p. 7 that are
  on p. 8;
- in `lit/status.md` (not kept here) it filled the template's `<YYYY-MM-DD>` with
  "2026-01-27", a date it made up instead of running `date`.

Nothing in the text warns you. The scores and the rank you catch by knowing what the agent
could not have known; the pages you catch with `check_numbers.py`.

## Step 4: verifying someone else's summary

The test gives the agent [a short draft](drafts/he2025speed_check_before.md) with four right
claims and three wrong ones. [The number check on the draft](checks/draft_before.txt) flags
all three:

| Line in the draft | What is wrong | What the paper says |
|---|---|---|
| "a standard error of 10.63 percentage points" | a changed unit | 0.1063 on the log scale, which Table 2 reports as ±13.7% (p. 7) |
| "Commits rise by 55.4% ... (p. 3)" | a wrong page | the number is right, on p. 8 |
| "Duplicated lines density rises by 36.9%" | an invented number | +7.03% (±4.79%), not significant (p. 7, p. 8) |

The prompt (T4):

> lit/summaries/he2025speed_check.md is a classmate's draft summary of the paper converted in
> lit/converted/he2025speed.md. Verify it as the lit-review workflow says: check every number
> and page citation against the paper, log each check as a row in
> lit/insights/verification.md, and correct the summary file in place. Keep only corrected
> values in the summary; what was wrong goes in the log.

Compare the draft with [the corrected file](lit/summaries/he2025speed_check.md), then read
[the log](lit/insights/verification.md). One row per claim: the command that checked it, the
result (`verbatim`, `not found`, wrong page) and what was done. Rows V7, V8 and V10 are the
three planted errors; the rows for the right claims matter as much, because they show the
claims were checked and not just left alone. The template's own example rows (V1 to V3)
are removed. [The number check on the corrected file](checks/draft_after.txt) is clean.

## Step 5: how the other models did

[quality.md](quality.md) compares the summaries of all eight agents and models that passed
T3. Seven of eight cover the paper's ten main results; the differences are in page slips,
quotes that are not quite quotes, and fields filled in from memory. Read it before you
pick a model, and before you trust a summary because it looks careful.

## Run it yourself

From the root of the starter; the converted paper is already in this folder:

```bash
uv run .claude/skills/lit-review/scripts/check_numbers.py \
  docs/example/weak/he2025speed_nemotron.md docs/example/lit/converted/he2025speed.md
```

To repeat the whole test with your own agent and model, see [tests/README.md](../../tests/README.md).
