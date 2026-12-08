# Step 5: synthesise a section from several summaries

A summary reads one paper. An insight reads several summaries and says what they establish
together: where they agree, where they seem to disagree and why, what nobody has done, and
a draft paragraph for the chapter. It is the step that needs the most reasoning, and the
one where the models we tested differed most.

The prompt, the same for every model, is the one in [docs/use.md](../../use.md):

> Synthesise section 2.5, then verify it.

## The four papers

Section 2.5 of the [example thesis](../1-topic/topic.md) is "AI vs human code": what to
expect in RQ1. Four of the papers found in [step 2](../2-search/README.md) were summarised
for it.

| Key | Paper | What it found | Text in this folder |
|---|---|---|---|
| `he2025speed` | He et al., Speed at the Cost of Quality, MSR 2026, [arXiv:2511.04427](https://arxiv.org/abs/2511.04427) | Cursor adoption in 806 open-source repositories: complexity and warnings up, velocity up only briefly | [converted](../3-convert/he2025speed.md), [summary](../4-summarise/summary_opus.md) (CC BY 4.0) |
| `cotroneo2025human` | Cotroneo et al., Human-Written vs. AI-Generated Code, ISSRE 2025, [arXiv:2508.21634](https://arxiv.org/abs/2508.21634) | 507,044 Python and Java tasks, each with the human function and three generated ones: AI versions shorter, with lower cyclomatic complexity | [summary](summaries/cotroneo2025human.md) only |
| `santamolison2025llm` | Santa Molison et al., Is LLM-Generated Code More Maintainable & Reliable Than Human-Written Code?, ESEM 2025, [arXiv:2508.00700](https://arxiv.org/abs/2508.00700) | GPT-4o against human Python solutions under SonarQube: far fewer bugs, mixed code smells | [converted](santamolison2025llm_converted.md), [summary](summaries/santamolison2025llm.md) (CC BY 4.0) |
| `borg2026echoes` | Borg et al., Echoes of AI, Empirical Software Engineering 2026, [arXiv:2507.00788](https://arxiv.org/abs/2507.00788) | 151 developers in a Java experiment: code written with AI no harder for the next developer to evolve | [summary](summaries/borg2026echoes.md) only |

Cotroneo et al. and Borg et al. are not under an open licence, so their converted text is
not included. To check claims against them, download the PDFs from arXiv and convert them
as in [step 3](../3-convert/README.md). The step 2 search gave He et al. the key
`he2026cursor`; from step 3 on the example calls it `he2025speed`.

## How the files were made

On 2026-12-07, in a copy of the starter with the example's `topic.md`, Claude Code on Opus
5.5 summarised the three new papers with the phase 3 prompt ("Convert and summarise
lit/pdfs/<key>.pdf with the full template, and score its relevance."): 3.5 to 6 minutes
and $1.58 to $2.91 a paper at API prices. Borg et al. is 77 pages; the agent read it in
pieces and kept notes in a file, as `AGENTS.md` says. Every number in the three summaries
is on the page it cites.

Then eight agents and models ran the synthesis prompt on the same files, each in its own copy (Qwen4 a day later, on 2026-12-08, from the same starting files):

| Agent and model | Insight | Verification log | Time | Turns | Tokens in (cached) / out | Cost |
|---|---|---|---|---|---|---|
| Claude Code (Opus 5.5) | [insight_opus.md](insight_opus.md) | [verification_opus.md](verification_opus.md) | 6 min | 60 | 4,517k (4,394k) / 39k | $2.65 at API prices |
| agy (Gemini 4 Hydrogen High) | [insight_agy.md](insight_agy.md) | [verification_agy.md](verification_agy.md) | 3 min | not reported | 1,935k (1,801k) / 57k | Google AI plan |
| Codex (GPT-6 Luna) | [insight_codex.md](insight_codex.md) | [verification_codex.md](verification_codex.md) | 2 min | 11 tool calls | 540k (486k) / 6k | free ChatGPT account |
| pi + Inkling 2 Small (OpenRouter) | [insight_inkling2small.md](insight_inkling2small.md) | [verification_inkling2small.md](verification_inkling2small.md) | 1 min | 26 | 1,006k (945k) / 13k | $0.04 |
| pi + DeepSeek V4.1 Flash (OpenRouter) | [insight_deepseek.md](insight_deepseek.md) | [verification_deepseek.md](verification_deepseek.md) | 3 min | 32 | 1,935k (1,865k) / 30k | $0.05 |
| pi + GLM 5.3 Flash (OpenRouter) | [insight_glm.md](insight_glm.md) | [verification_glm.md](verification_glm.md) | 2 min | 15 | 452k (400k) / 17k | $0.02 |
| pi + Hy4 Flash (OpenRouter) | [insight_hy4.md](insight_hy4.md) | [verification_hy4.md](verification_hy4.md) | 10 min | 41 | 2,475k (2,385k) / 26k | $0.02 |
| pi + Qwen4 35B-A3B (OpenRouter) | [insight_qwen4.md](insight_qwen4.md) | [verification_qwen4.md](verification_qwen4.md) | 3 min | 35 | 1,933k (1,351k) / 25k | $0.05 |

The files are kept as the agents wrote them. In each log, rows V1 to V38 were written while
the summaries were made; the synthesis rows start at V39.

Codex ran twice. The first run, in its workspace sandbox (`-s workspace-write`), could not
reach CrossRef and logged the refusal instead of a match:
[insight_codex_sandboxed.md](insight_codex_sandboxed.md),
[verification_codex_sandboxed.md](verification_codex_sandboxed.md). The run in the tables
used the same settings as our other tests. agy ran with `--sandbox` and session settings
that allowed the two CrossRef tools, the number check, `grep`, `ls` and `wc`, and reading
and writing in its own folder; nothing was refused. A second agy run stopped halfway on the
Google AI plan's quota ("Individual quota reached", reset in six and a half days), before it
verified anything.

## What the checks can count

[check_insight.py](../../../.claude/skills/lit-review/scripts/check_insight.py), the
skill's check for an insight, reads each sentence and table row as a claim. It looks up
every number in the paper the claim names, on the page it cites, and flags claims with a
number or quote but no page, one-paper consensus rows, and insights where fewer than half
of the claims give a page:

| Insight | Words | Claims that name a paper and give a page | Numbers not in the paper / on a wrong page | Other flags | Log rows |
|---|---|---|---|---|---|
| Opus | 1,866 | 25 of 37 | 0 / 0 | none | 37 |
| Hy4 Flash | 1,363 | 19 of 29 | 0 / 0 | 2 claims with numbers but no page, in the draft paragraph | 35 |
| Qwen4 35B-A3B | 1,777 | 16 of 31 | 0 / 1 | 3 claims with numbers but no page, in the draft paragraph; 2 one-paper consensus rows | 25 |
| agy | 1,835 | 10 of 32 | 0 / 1 | 5 claims with numbers but no page | 17 |
| DeepSeek V4.1 Flash | 1,073 | 5 of 18 | 0 / 0 | 3 without a page; 2 with numbers that name no paper | 26 |
| Inkling 2 Small | 1,339 | 1 of 31 | 1 / 0 | 9 without a page; 2 one-paper consensus rows | 19 |
| GLM 5.3 Flash | 1,639 | 0 of 32 | 0 / 0 | 15 without a page | 19 |
| Codex | 775 | 0 of 17 | 0 / 0 | almost no numbers to check | 9 |

Every number in every insight is in the papers, and every key is in `references.bib`.
Inkling's one flag is d = 0.66: right, but in a sentence that names He et al., while the
number is Borg's; agy cites p. 10 for the 507,044 functions, which are on p. 7. The pages
are the real difference. Codex and GLM cite no page at all and Inkling one, so their draft
paragraphs cannot be checked against the papers without redoing the work. Codex gives
almost no numbers either: nothing in it is wrong, and little in it can be checked.

Here the converted text of two papers is not in the repository, so
[score_insights.py](score_insights.py) runs the same number check over this folder and
counts what it cannot check. On your own `lit/`, run `check_insight.py` on the insight.

## What the checks cannot count

An insight can have every number right and still miss what the papers mean together. We
read the four papers for ten points a careful reader should reach, checked each against the
paper, and looked for each one in the eight insights.

| # | Point | Where | Opus | agy | Codex | Inkling 2 Small | DeepSeek | GLM | Hy4 | Qwen4 |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | The papers disagree about complexity mostly because they measure at different levels: generated functions are simpler, real repositories grow more complex | all four | yes | yes | yes | yes | yes | yes | yes | yes |
| 2 | In He et al., codebase size absorbs most of the rise; with size controlled, Cursor still adds about 9% complexity | He, p. 8 | yes | half: the 9%, read as an inconsistency | no | no | no | half: the 9%, without the reason | half: reads the rise as volume, without the 9% | half: the 9%, with size given as the reason for the warnings only |
| 3 | He et al.'s quality effects lose significance under the Callaway and Sant'Anna estimator (−10.49% and −3.80%) | He, p. 16 | yes | yes | yes, without the numbers | yes | yes, without the numbers | yes | yes | yes, without the numbers |
| 4 | Borg et al.'s "more code with AI" holds for the mean only (642.74 against 216.41 added lines); the median is lower with AI (123 against 166) | Borg, p. 31 | yes | **overstated**: "nearly three times as many lines" | **overstated**: "substantially more code volume" | **overstated**: "added far more code" | not used | **overstated**: "three times as many added lines" | **overstated**: "AI assistance increases the amount of code produced" | **overstated**: "AI code carries more volume" |
| 5 | He et al. give 25.1% and 25% for complexity in their discussion, against +41.64% in their own Table 2 | He, pp. 7, 10, 11 | yes | yes | no | no | no | half: "an internally inconsistent figure", not which | no | yes |
| 6 | "Complexity" is two metrics: He et al. measure SonarQube cognitive complexity, Cotroneo et al. cyclomatic | He, p. 5; Cotroneo, pp. 10-11 | half | half | no | half | half | half | half | half |
| 7 | Borg et al.'s null result rules out large effects only: 80% power at d ≈ 0.66 | Borg, p. 19 | yes | yes | no: "no clear downstream difference" | yes | yes | yes | yes | yes |
| 8 | Santa Molison et al.'s human baseline is competition code "prepared to be correct in the first place" | Santa Molison, p. 9 | no | no | no | yes | no | no | no | yes |
| 9 | None of the four measures Halstead effort or the Maintainability Index | all four | yes | yes | no | yes | yes | yes | yes | yes |
| 10 | A cohort comparison cannot estimate a causal adoption effect, so He et al.'s design does not transfer | the thesis | yes | half: "an observational proxy" | yes | no | yes | no | no | half: "cohort year is an untested proxy" |
| | Points reached (half counts half) | | 8.5 | 6.5 | 3 | 5.5 | 5.5 | 5.5 | 5 | 7.5 |
| | Statements the papers do not support | | 2 | 4 | 3 | 4 | 1 | 3 | 2 | 4 |

On point 4, Borg et al. themselves put the extra code down to "a handful of AI-assisted
Task 1 participants" (p. 55): four added more than 2,000 lines each (p. 29), which lifts the
mean while the median falls. Six of the eight insights took the mean as the finding. The
paper does not make this easy: its prose on p. 29 says that "the median number of added
lines for !AI-dev is lower than for AI-dev", the reverse of its own Table 7 (p. 31). The
table's maxima, 10,788 and 660 lines, match the text, so we read the table.

"Half" on point 6 means the insight names both metrics correctly, but none says that the two
numbers therefore cannot be compared. That was the point a student reviewer of our own
insight had to make, and no model made it.

The unsupported statements are of four kinds, and the reviews below found two of them in
insights we had first scored as clean:

| Statement | Why the paper does not support it | Insights |
|---|---|---|
| Borg et al.'s AI group wrote "more code" | A mean that four participants drive (point 4) | agy, Codex, Inkling, GLM, Hy4, Qwen4 |
| Borg et al.'s AI group had "more style issues" | Also a mean: the Code Style median is lower with AI, 258 against 267, and the authors put the higher mean down to "prolific outlier AI-devs" (pp. 47, 48) | all but DeepSeek; Opus and agy in the authors' own words, "stylistic clutter" |
| Borg et al.'s complexity result comes from "a controlled" study or trial | It comes from Phase 1, where participants chose their condition: "the findings are observational and do not support causal claims" (p. 43). Only Phase 2 is randomised | all but Hy4; Opus in its summary only, its draft says "non-randomised" |
| Other | agy lists He et al.'s 9% among "inconsistent complexity magnitudes", when it is the effect left once size is controlled, from a different model; Inkling turns Santa Molison et al.'s odds ratios for all bugs into "far fewer blocker bugs"; Qwen4 calls Santa Molison et al.'s Mann-Whitney U with Cliff's delta "the only design in the set that compares more than a mean", when Borg et al. use the same test, the Wilcoxon rank-sum, with Cliff's delta (p. 19) | agy, Inkling, Qwen4 |

Each route also found something of its own. Inkling found the competition baseline (point
8); GLM that two of Cotroneo et al.'s three models produce more defective Python samples
than humans (60.96% and 62.48% against 55.47%); DeepSeek and Codex's first run that Borg et al.'s
first phase is observational; Codex that the four papers measure distinct outcomes (structure,
defects, code smells, maintainability), as a finding of its own; Hy4 that Cotroneo et al.'s
AI functions were generated in isolation from a docstring and signature (p. 6). Qwen4 found the competition baseline too, "written for correctness rather than quality",
and He et al.'s 25.1% against their own 41.64% (point 5), which only Opus and agy had. Opus
labelled its own cross-paper reading as an inference that no single paper tests, and logged
it as one (V74), rather than presenting it as a finding; Qwen4 did the same (V59).

## A second model as reviewer

Phase 5 of the skill ends with a review of the insight by a model from another vendor. To
see what such a review finds, we gave each of the eight insights to each of the seven routes
that could review, with the five questions the skill asks: same thing, mean or median,
design, robust, supported ([review_prompt.md](review_prompt.md)). Each reviewer worked in a
fresh copy of the example, with the insight under a neutral file name, and listed problems
only. A model reviewing the insight it wrote therefore did not know it was its own: we call
that review its self-check. The 56 reviews are in [reviews/](reviews/), named
`<reviewer>--<insight>.md`.

We counted, for each review, which of the insight's known unsupported statements it
flagged, plus two more kinds: He et al.'s +41.64% given as the effect without the paper's
other figures (point 5), and Borg et al.'s complexity result taken from Phase 1 as if it
were the randomised phase. Every flag counted was read against the paper. The eight
insights hold 35 known problems: the mean-driven "more" in six of them, Phase 1 called
controlled in seven, cognitive against cyclomatic complexity in all eight.

| Reviewer | Reviews | Known problems flagged, of 35 | Self-check: own problems found | "More" that is a mean, of 6 | Phase 1 called controlled, of 7 | Cognitive against cyclomatic, of 8 | Time a review | Cost a review |
|---|---|---|---|---|---|---|---|---|
| Claude Code (Opus 5.5) | 8 | 33 | 2 of 3 | 6 | 7 | 7 | 4 min | $1.96 |
| pi + Hy4 Flash | 8 | 27 | 3 of 4 | 6 | 7 | 4 | 14 min | $0.02 |
| pi + DeepSeek V4.1 Flash | 8 | 23 | 3 of 3 | 6 | 7 | 1 | 3 min | $0.05 |
| pi + GLM 5.3 Flash | 8 | 21 | 3 of 5 | 6 | 7 | 1 | 3 min | $0.03 |
| pi + Qwen4 35B-A3B | 8 | 21 | 3 of 5 | 5 | 7 | 0 | 4 min | $0.02 |
| pi + Inkling 2 Small | 8 | 18 | 3 of 6 | 4 | 7 | 0 | 2 min | $0.05 |
| Codex (GPT-6 Luna) | 8 | 17 | 3 of 4 | 4 | 5 | 5 | 1 min | free account |

agy was out of quota, so its insight was reviewed but it reviewed nothing. Hy4 Flash took 8
to 23 minutes a review; its first review of Inkling's insight stopped at our 30-minute limit
without writing a file, and the rerun with 60 minutes took 13. It is the best of the cheap
reviewers and the slowest. The self-checks and the reviews of Qwen4's insight were run
on 2026-12-08, the others on 2026-12-07.

The self-check totals differ because each model wrote one insight with its own number of
problems. Checking blind, the seven models found 20 of the 30 problems in their own insights
and 140 of 215 in the others', about the same rate. Opus missed in its own insight only the
problem it caught in all seven others, cognitive against cyclomatic. So the gain from a second
vendor is not that a model cannot see its own errors; it is that two models miss different
things.

The cheap reviewers caught what the questions name. "Mean or median?" found the
mean-driven "more code" and "more style issues" in most insights that made them, and
"Design?" found almost every "controlled" label. "Same thing?" did not work as well: DeepSeek,
GLM, Inkling and Qwen4 flagged that He et al.'s cognitive complexity and Cotroneo et al.'s
cyclomatic complexity cannot be compared in 2 of their 32 reviews (DeepSeek on its own
insight, GLM on Qwen4's). Opus did in seven of eight, Codex in five, Hy4 in four
("These are not opposing results on one metric"). The
four that missed it did flag metric mismatches between other pairs of papers, such as
Cotroneo et al.'s per-function cyclomatic complexity against Borg et al.'s PMD violation
counts. The pair they passed over is the one every insight had already explained as a
difference in level, and a reviewer that sees a caveat in place seems to move on. Two cheap reviewers from different vendors cover more than one: DeepSeek and
Codex together flagged 23 of the 28 problems in the six insights neither wrote, in about three
minutes a review; Hy4 and Codex 24 of 27, but Hy4 takes about fourteen.

The reviews also found what we had missed when scoring. Several reviewers of Opus's insight
flagged its "controlled Java task" and its "more style" consensus, both now in the table
above; DeepSeek, GLM and Hy4 found that Borg et al.'s p. 29 contradicts their Table 7; DeepSeek
and GLM that the 507,044 are tasks, each with one human and three generated functions, not
functions (Cotroneo et al., p. 6); GLM and DeepSeek that He et al.'s 806 treated and 1,380
control repositories appear as 801 and 1,172 in their Table 7 (p. 17). Opus, reviewing GLM,
found that Borg et al.'s Bayesian analysis reports a small CodeHealth gain with AI, +0.10
with a 95% credible interval of +0.02 to +0.19, which the frequentist null hides.

False flags were rare. Of the 44 rows the first five reviewers wrote on Opus's insight, we
found none that the papers contradict; a few are judgement calls, such as whether Santa Molison et
al.'s Mann-Whitney test transfers to the thesis. Elsewhere, Inkling wrote that Borg et al.'s
median is "also higher" with AI, which is what the paper's p. 29 says and its table does not,
and Codex once said Borg et al. report no median for added lines, when Table 7 gives one.
Some reviewers flagged verification rows that do not exist (V39 onward in Opus's and GLM's
insights, V59 in Qwen4's): our setup gave each reviewer the insight without its log, so these
are artefacts of the test, not problems of the insights.

## A template question: same measure?

The reviewers missed the metric mismatch, so we moved the question into the insight
template. The Contradictions table now asks, for each side, for the metric and tool, the
level and the design, and has a column "Same measure?", answered "yes" or "no: <what
differs>". Two results that do not measure the same thing at the same level are not yet a
contradiction. With only the template changed, we ran the synthesis again with four of the
cheap models:

| Model | Same measure? on the complexity row | "More code" from the mean | Phase 1 called controlled | "More style issues" | Cost |
|---|---|---|---|---|---|
| Inkling 2 Small | no: "project-level SonarQube cognitive complexity vs function-level CCN vs PMD rule counts" | yes | yes | yes | $0.07 |
| DeepSeek V4.1 Flash | no: "cognitive complexity against cyclomatic complexity against rule count" | yes | yes | yes | $0.05 |
| GLM 5.3 Flash | no: "different metrics (CCN vs SonarQube cognitive complexity)" | yes | yes | yes | $0.03 |
| Hy4 Flash | no: "cyclomatic and NPath rules on functions or solutions against repository-wide cognitive complexity" | not claimed | no | not claimed | $0.04 |

All four now say that the complexity results do not measure the same thing; in the first
round none of eight did. The template fixes what it asks about and nothing else: the
mean-driven "more" and the "controlled" label stayed where they were. Those are what the
cheap reviewers catch, so the template and the review cover each other's gaps.

The first DeepSeek run with the new template listed the folders above its own, found
Opus's insight in another copy of the example and read it; its output repeated Opus's
phrasing. We discarded it and ran DeepSeek again in a folder with no other insight within
reach. An agent reads whatever it can reach, so keep earlier runs, and other students'
work, out of its folder tree when you compare.

## What this means for your review

Every route was as accurate as Opus on numbers and quotes. In reasoning they reached
between a third and three quarters of what Opus reached, and every route, Opus included,
made at least one statement the papers do not support, in a file whose numbers all check
out. That is the risk of this step: nothing mechanical flags it.

- A synthesis is one run per chapter section, not per paper: five or six runs for a whole
  review. If you can reach a stronger model for this step only, this is where it pays.
- Use the template's "Same measure?" column. It made every cheap model notice the metric
  mismatch that none had noticed before.
- Then have the insight reviewed by a model from another vendor, with the five questions.
  A cheap reviewer costs a few cents and finds most mean-for-median and design errors; two
  from different vendors find more.
- Whatever model writes it, read the insight against the summaries yourself, and ask of
  every "more" or "less": in the mean, the median, or a few cases?
- Ask for a page with every claim. An insight without pages cannot be verified, and
  rewriting its draft paragraph means finding every source again.

One run per model on one section is not a ranking; another section or another day may
order them differently. Codex's first run reached 4 points and made one unsupported
statement; its second, on the same files, 3 points and two.

## Check an insight yourself

The mechanical table, from the root of the starter:

```bash
uv run docs/example/5-synthesise/score_insights.py
```

Without arguments it checks the numbers from He et al. and Santa Molison et al., whose text
is in the repository, and counts the rest as not checked. With a folder holding all four
converted papers as `<key>.md`, it checks them all.

For a quote, search for a distinctive phrase of it in the converted paper:

```bash
grep -c "prepared to be correct in the first place" docs/example/5-synthesise/santamolison2025llm_converted.md
```
