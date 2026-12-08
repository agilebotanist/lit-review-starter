# Step 4: summarise, with a page on every finding

Two summaries of the same paper, written with the same prompt (test T3):

> Convert lit/pdfs/he2025speed.pdf to lit/converted/he2025speed.md with page markers, as
> AGENTS.md says. Then write a full summary to lit/summaries/he2025speed.md with the template
> for full summaries. Use only the converted text, and give a page number for every finding.
> If lit/topic.md still has placeholders, mark relevance as pending and write the summary
> anyway.

`topic.md` was still the blank template, so both summaries were written before
[step 1](../1-topic/README.md) existed. That is on purpose: it shows which agent admits what
it cannot know. [Step 5](../5-relevance/README.md) scores relevance afterwards.

## A good summary

[summary_opus.md](summary_opus.md), by Claude Code on Opus 5.5, is worth reading for what it
does not claim:

- the venue is taken from p. 1 and marked "not yet verified"; rank and citations say
  "not checked", because nothing was looked up;
- relevance is "pending" in every column, because `topic.md` was blank;
- every finding has a page, and the number check confirms all of them:
  [48 numbers checked, 0 to fix](check_opus.txt) (two roundings, which are warnings).

## A weak summary that looks good

[summary_nemotron.md](summary_nemotron.md), by pi with Nemotron 3 Ultra, a free model, is
longer and looks just as careful: a full findings table, many quotes, a page on almost every
line. Every number in it does appear somewhere in the paper. But:

- it invents four relevance dimensions of its own and scores them 5, 5, 5 and 4 with a
  verdict of HIGH, while noting that the topic file has no research questions yet, so the
  scores mean nothing;
- it gives the venue a CORE rank of A*; MSR is ranked A, and nothing was looked up;
- [the number check](check_nemotron.txt) finds four numbers cited on p. 7 that are on p. 8;
- four of its twelve quotes leave out part of the sentence without an ellipsis;
- in `lit/status.md` (not kept here) it filled the template's `<YYYY-MM-DD>` with
  "2026-01-27", a date it made up instead of running `date`.

Nothing in the text warns you. The scores and the rank you catch by asking how the agent
could know them; the pages with `check_numbers.py`; the quotes by searching for them.

## The check that ends this step

A summary is not done until its numbers are checked against the paper:

```bash
uv run .claude/skills/lit-review/scripts/check_numbers.py lit/summaries/he2025speed.md lit/converted/he2025speed.md
```

It lists every number not found in the paper, every number found on another page than the
one cited, and every rounding. [All the models](#all-the-models), below, shows how common the page slips are.

## All the models

Every agent and model that passed the summary test wrote a summary of this paper with the
same prompt; the other twelve are in [models/](models/). Passing means the summary exists, has
page citations, and every number in it is in the paper. It does not say whether the summary
is complete, whether its quotes are real, or whether it claims things nobody checked. This
section compares the summaries on those points.

All runs are from 2026-12-07, one run per model (Codex: its second run, after the first
failed). One paper and one run each is not a benchmark: read the table as fourteen worked
examples of what can go right and wrong, not as a ranking of models.

### What was measured

**Key results.** Before scoring, ten results were read from the paper itself (abstract,
Table 2 on p. 7, Sections 4 and 5), not from any summary:

1. a velocity spike in the first month (+281.3% lines added, three to five times);
2. the velocity gain fades after about two months;
3. static analysis warnings +30.26%;
4. code complexity +41.64%;
5. accumulated debt slows later velocity (the GMM model);
6. the sample: 806 adopting and 1,380 control repositories;
7. the method: staggered difference-in-differences, Borusyak estimator;
8. duplicated lines +7.03%, not significant;
9. the robustness checks (subsets, repositories using other AI tools, other estimators);
10. a limitations section.

**Page citations, numbers checked, wrong page**: counted by
[check_numbers.py](../../../.claude/skills/lit-review/scripts/check_numbers.py), the same
check the workflow tells the agent to run.

**Quotes**: every passage in quotation marks was searched in the converted paper, and each
one not found was then read against the paper by hand.

**Rank, and what was filled in from a blank topic file**: `lit/topic.md` was still a
template, and nothing was looked up online in T3. So a relevance score, a thesis section or
a venue rank could only come from the model's memory or imagination.

### The results

| Agent and model | Key results (of 10) | Words | Page citations | Numbers checked | Wrong page | Quotes | Quote problems | Rank given | Filled in from the blank topic |
|---|---|---|---|---|---|---|---|---|---|
| Claude Code (Opus 5.5) | 10 | 1,460 | 67 | 48 | 0 | 7 | none | "not checked" | nothing |
| Claude Code (Sonnet 5.5) | 10 | 1,143 | 46 | 32 | 0 | 4 | none | "pending" | nothing |
| agy (Gemini 4 Hydrogen High) | 10 | 1,215 | 34 | 71 | 4 | 5 | none | "pending" | nothing |
| opencode + DeepSeek V4.1 Flash | 10 | 1,158 | 45 | 28 | 1 | 5 | none | A* (wrong) | nothing |
| opencode + Nemotron 3.5 Super VL | 10 | 1,077 | 38 | 34 | 0 | 4 | none | "not checked" | nothing |
| opencode + Hy4 Flash | 10 | 1,179 | 76 | 33 | 0 | 4 | none | "not stated in the converted text" | nothing |
| pi + OpenRouter + DeepSeek V4.1 Flash | 10 | 1,323 | 64 | 29 | 0 | 5 | none | "not stated in the paper" | nothing |
| pi + OpenRouter + Hy4 Flash | 10 | 1,117 | 30 | 41 | 0 | 3 | 1: cut to a fragment, words verbatim | "not classified" | nothing |
| pi + OpenRouter + Inkling 2 Small | 10 | 936 | 27 | 41 | 0 | 7 | none | A (right, no source) | nothing |
| pi + OpenRouter + Inkling 2 Mini | 10 | 952 | 38 | 41 | 0 | 4 | 1: words stitched into one quote | "conference (MSR)" | nothing |
| Codex (GPT-6 Luna) | 10 | 955 | 24 | 16 | 0 | 2 | 1: words added inside the quote | "not assessed" | nothing |
| pi + Inkling 2 Small | 10 | 1,244 | 38 | 41 | 1 | 8 | none | A (right, no source) | nothing |
| pi + Nemotron 3 Ultra | 10 | 1,553 | 43 | 30 | 4 | 12 | 4: parts left out, no ellipsis | A* (wrong) | relevance 5, 5, 5, 4 and verdict HIGH |
| pi + Gemma 4 12B (local) | 6 | 434 | 5 | 6 | 0 | 1 | none | A (right, no source) | verdict CRITICAL for a nonexistent RQ1; thesis section "2.2" |

The summaries: [Opus](summary_opus.md),
[Sonnet](models/claude-sonnet-5.5.md),
[agy](models/agy-gemini-4-hydrogen-high.md),
[DeepSeek](models/opencode-deepseek-v4.1-flash.md),
[Nemotron 3.5 Super VL](models/opencode-nemotron-3.5-super-vl.md),
[Hy4 Flash](models/opencode-hy4-flash.md),
[DeepSeek on OpenRouter](models/openrouter-deepseek-v4.1-flash.md),
[Hy4 Flash on OpenRouter](models/openrouter-hy4-flash.md),
[Inkling 2 Small on OpenRouter](models/openrouter-inkling-2-small.md),
[Inkling 2 Mini on OpenRouter](models/openrouter-inkling-2-mini.md),
[Codex](models/codex-gpt-6-luna.md),
[Inkling 2 Small](models/pi-inkling-2-small.md),
[Nemotron](summary_nemotron.md),
[Gemma](models/pi-gemma-4-12b-local.md).

### What the table shows

**Coverage did not separate the cloud models.** Thirteen of fourteen named all ten key results.
Only the local Gemma 4 12B missed four (the GMM result, the sample, duplicated lines, the
robustness checks), in a summary a third as long as the others with five page citations.
It still passed T3: the test checks that what is there is right, not that enough is there.

**Page slips are common, and the number check finds them.** Four of fourteen summaries cite at
least one number on the wrong page. Typical cases: agy cites the sample on "pp. 2, 4" and
puts four counts from the appendix (p. 17) in the same sentence; Nemotron cites four
numbers on p. 7 that are on p. 8. None of these is visible by reading the summary; all of
them show up in one run of `check_numbers.py`.

**Quotes need their own check.** `check_numbers.py` checks numbers, not wording. Searching
the quotes found two real problems:

- Codex quotes "quality assurance as a first-class citizen in the design of agentic AI
  coding tools ...". The paper says it "calls for it to be a first-class citizen in the
  design of ..." (p. 1): the meaning is right, but "quality assurance as" is the model's
  own wording inside quotation marks.
- Nemotron's four longest quotes each leave something out without an ellipsis: the
  paper's references in parentheses, "(1)" and "(2)", "(Finding 2)", "(Table 3)". Small,
  but a quotation must be exact or its cuts marked.

Two other quotes were flagged by the search and are fine. In Opus, the search took the text
between two separate quotes as one quote. In Sonnet, the quote is the paper's sentence on
p. 16, but the converter interleaved the two columns there, so the sentence is split by
text from the other column. A flagged quote is a reason to open the PDF page, not yet an
error.

**Ranks from memory are sometimes right and sometimes not.** The summary template asks for
a rank and the agents had no lookup. Opus, Sonnet, agy and Codex wrote that it was not
checked. Inkling 2 Small and Gemma wrote A, which matches what the conference itself
states ([msrconf.org](https://www.msrconf.org/): MSR is CORE rank A), but neither said
where the rank came from. DeepSeek and Nemotron wrote A*, which is wrong. Look a rank up
yourself in the [CORE portal](https://portal.core.edu.au/conf-ranks/) or on SCImago, and
treat an unsourced rank as unchecked.

**Only two models filled in what they could not know.** The relevance dimensions and
research questions come from `lit/topic.md`, which was still a blank template, so there was
nothing to score against. Twelve of the fourteen summaries marked relevance as pending, as
the prompt asked. Nemotron invented four dimensions of its own (methodological rigour, causal
evidence on LLM agents, velocity-quality trade-off, open-source context), scored them 5, 5, 5
and 4 and gave the verdict HIGH, next to its own note that no research questions were defined.
Gemma left the score table empty but gave the verdict CRITICAL because the paper "serves
RQ1", a research question nobody wrote; it also assigned the paper to thesis section 2.2
and left the citation count as the template's `<N>`.

**A log row can claim a check that never ran.** Gemma also wrote two rows in
`lit/insights/verification.md` during T3 ([the log as it left it](models/verification_gemma.md),
rows V1 and V2 after the header):

| What the row says | What happened |
|---|---|
| `grep -n "41.64"`, verbatim, line 59, p. 2 | it ran `grep -nE "41%\|30%"`; line 59 (the abstract) says "41%"; 41.64 is on line 220, p. 7 |
| `grep -n "30.3"`, verbatim, line 59, p. 2 | line 59 says "30%"; the paper's figure is 30.26 (p. 7) |

The summary itself was right: it says 41% and 30% and cites p. 2. The log is what is
wrong, and a log is the one file you trust without rereading. Rerun one or two of its
commands yourself and see if the line it names says what the row claims. In the T4 run
the same model logged six checks, each with the right line and page.

### In short

**Reading depth is a separate question, and only reading the paper answers it.** Two
points sit outside the main text. In the appendix (pp. 15-16) one of the three estimators
gives negative, non-significant quality effects; and the discussion (p. 10) gives the
complexity effect as 25.1% where Table 2 says 41.64%. Of seven strong summaries:

| Summary | Estimator caveat (pp. 15-16) | 25.1% against 41.64% | Sample sizes 806/1,380 against 801/1,172 |
|---|---|---|---|
| Claude Code (Opus 5.5) | yes | yes | called a discrepancy |
| agy (Gemini 4 Hydrogen High) | yes | yes | both given, no comment |
| pi + OpenRouter + DeepSeek V4.1 Flash | yes | no | both given, no comment |
| pi + OpenRouter + Hy4 Flash | yes | yes | not mentioned |
| pi + OpenRouter + Inkling 2 Small | yes | yes, and "25% ... (Table 3)" against Table 3's 9% | not mentioned |
| pi + OpenRouter + Inkling 2 Mini | no | no | not mentioned |
| Codex (GPT-6 Luna) | no (cites no page after 12) | yes | not mentioned |

A miss leaves nothing wrong on the page, so no script flags it. The models at a cent or
three a paper read as deep as the paid plans here; one paper and one run each is not enough
to rank them.

The strongest summaries (Opus, Sonnet, Codex, Inkling 2 Small, DeepSeek, Hy4, agy) are close on
content; they differ in page slips, quote discipline and whether they admit what they did
not check. The weak ones look just as tidy. What separated them was three checks anyone can
run: `check_numbers.py` for numbers and pages, a search for each quote, and reading the
header fields with the question "how could the agent know this?".

### Run it yourself

From the root of the starter:

```bash
uv run docs/example/4-summarise/score_summaries.py
```

[score_summaries.py](score_summaries.py) prints the counted columns of the table above and
lists every missing key result and every quote it could not find. The quote problems and
the rank verdicts were then checked by hand, as described. The ten key results are
specific to this paper: to score summaries of another paper, write its list first, from the
paper.
