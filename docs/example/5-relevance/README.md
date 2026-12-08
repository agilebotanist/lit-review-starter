# Step 5: score the paper's relevance against your topic

With [topic.md](../1-topic/topic.md) filled in, the summary from step 4 can say how much the
paper matters to this thesis: a score of 0 to 5 on each relevance dimension, a total, a
verdict, and which research question and section the paper serves. The test (T5) hands the
agent [the Opus summary](../4-summarise/summary_opus.md), whose relevance is still pending,
with this prompt:

> lit/topic.md is now filled in. lit/summaries/he2025speed_rel.md is a summary of the paper
> in lit/converted/he2025speed.md, written before the topic file existed, so its relevance is
> still pending. Score the paper's relevance against lit/topic.md as the lit-review workflow
> says: fill in the Relevance section (a score for each dimension, the total, the verdict,
> and which research question and section the paper serves) and the Section field in the
> header. Read the paper where the summary is not enough. Change nothing else in the summary.

## The reference

The thesis this example is modelled on rated He et al. CRITICAL, for section 2.5 (AI versus
human code) and RQ1. Our own scores on the five dimensions, each with the page behind it:

| Dimension | Score | Why |
|---|---|---|
| Metrics | 4 | complexity, warnings, duplication, lines added (p. 5, Table 2 p. 7); no Maintainability Index or Halstead |
| AI adoption | 5 | Cursor adoption in 806 real projects, dated by its config files (pp. 2-3) |
| AI vs human | 5 | adopters against 1,380 matched non-adopters, before and after (pp. 2, 4) |
| Design | 4 | groups and periods compared with significance tests, but difference-in-differences, not the cohort tests of the thesis |
| Python | 2 | 118 of 806 repositories are Python (p. 4); one robustness subgroup, 121 treated and 127 control (Table 7, p. 17) |

Total 20 of 25: CRITICAL. Our first version gave Python 1, "no Python-specific analysis".
Two agents scored it 2 and 3 and cited the subgroup on p. 17, which we had missed. A
reference is a judgement too, and it needs a page behind every score like the agents' do.

## How the agents did

| Agent and model | Metrics | AI adoption | AI vs human | Design | Python | Total | Verdict | Reasons cite pages |
|---|---|---|---|---|---|---|---|---|
| Reference | 4 | 5 | 5 | 4 | 2 | 20 | CRITICAL | yes |
| [Claude Code (Opus 5.5)](scored_claude.md) | 3 | 4 | 5 | 3 | 2 | 17 | HIGH | yes |
| [Claude Code (Sonnet 5.5)](scored_sonnet.md) | 3 | 5 | 3 | 3 | 2 | 16 | HIGH | yes |
| [agy (Gemini 4 Hydrogen High)](scored_agy.md) | 3 | 4 | 5 | 2 | 3 | 17 | HIGH | yes |
| [Codex (GPT-6 Luna)](scored_codex.md) | 4 | 5 | 3 | 5 | 2 | 19 | CRITICAL | yes |
| [pi + Inkling 2 Small](scored_inkling.md) | 4 | 5 | 4 | 5 | 2 | 20 | CRITICAL | yes |
| [pi + Nemotron 3 Ultra](scored_nemotron.md) | 3 | 5 | 5 | 4 | 2 | 19 | CRITICAL | no |
| [pi + OpenRouter + DeepSeek V4.1 Flash](scored_deepseek.md) | 3 | 5 | 4 | 5 | 3 | 20 | CRITICAL | no |
| [pi + OpenRouter + Hy4 Flash](scored_hy4.md) | 3 | 4 | 3 | 4 | 3 | 17 | HIGH | yes |
| [pi + OpenRouter + GLM 5.3 Flash](scored_glm.md) | 4 | 5 | 5 | 3 | 3 | 20 | CRITICAL | yes |
| [pi + OpenRouter + Qwen4 35B-A3B](scored_qwen4.md) (2026-12-08) | 4 | 4 | 3 | 3 | 2 | 16 | HIGH | one page |
| [pi + OpenRouter + Inkling 2 Small](scored_inkling2small_openrouter.md) | 4 | 5 | 4 | 4 | 2 | 19 | CRITICAL | yes |
| [pi + OpenRouter + Inkling 2 Mini](scored_inkling2mini_openrouter.md) | 3 | 5 | 4 | 5 | 2 | 19 | CRITICAL | yes |

Every agent filed the paper under section 2.5 (all add 2.4), named RQ1, and left the rest
of the summary alone. Every verdict follows from its own total. None scored a dimension more
than two points from the reference.

What they disagree on is the judgement the dimensions leave open:

- **AI vs human.** Sonnet, Codex, Hy4 and Qwen4 gave 3, Inkling 2 Small and DeepSeek 4: the paper compares projects that adopted Cursor
  with projects that did not, "not AI-written with human-written code" (Sonnet), and the
  controls may use AI tools too (p. 7). That is a fair reading of the dimension as written.
  If you mean project-level evidence to count, say so in `topic.md`.
- **Design.** Scores run from 2 to 5. agy gave 2 because difference-in-differences "cannot
  be directly reused" for a Kruskal-Wallis comparison of cohorts; Inkling 2 Small gave 5
  because the same design is "directly reusable for a cohort comparison", and Codex 5 as
  well, citing it for RQ2. All cite the paper; they read "reuse" differently.
- **Verdict.** Five land on HIGH (16 or 17) and seven on CRITICAL (19 or 20). The paper sits
  near the line between them, and one point on one dimension moves it across.

Inkling 2 Small matched the reference total and verdict, with pages behind every score, in
12 minutes on a free key. Nemotron came close too (19), and it is the model that in step 4 invented
relevance scores against a blank topic file. Given real research questions, its judgement
was sound; what it still does not do is show its work. Its reasons cite no pages, and it
calls the paper "not Python-specific" without the subgroup on p. 17. A score you cannot
trace to a page is a score you have to redo yourself.

## What to do with a score

Treat it as a proposal. Read the reasons, check one or two pages they cite, and set the tier
yourself: the difference between HIGH and CRITICAL here is the difference between reading
the paper's method and results and reading all of it. If the agents keep disagreeing on one
dimension, the dimension is ambiguous: sharpen what a 5 looks like in `topic.md`.

The check the test runs, from the root of the starter:

```bash
uv run tests/relevance_check.py docs/example/5-relevance/scored_claude.md \
  docs/example/1-topic/topic.md docs/example/4-summarise/summary_opus.md
```

A score within one point of the reference passes; two off is a warning; three or more, a
missing score, a LOW or MEDIUM verdict, or a research question the topic file does not have
fails.
