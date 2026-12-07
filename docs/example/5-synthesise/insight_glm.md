# Section 2.5 — AI vs human code (aiqa)

**Papers:** 4 | **Updated:** 2026-12-07

Four of the nine papers in `status.md` have full summaries: `he2025speed`,
`cotroneo2025human`, `santamolison2025llm`, `borg2026echoes`. The other five
(`dakhel2023copilot`, `liu2024refining`, `nguyen2022copilot`, `yetistiren2022copilot`,
`siddiq2022smells`) are still awaiting conversion and summarisation; this synthesis covers
the four and must be revisited once the remaining two downloaded PDFs are summarised.

## Summary

The literature on the quality of AI-assisted code splits by the level at which it measures.
At function and task level, the evidence agrees: code produced by a model, or by a
developer working with an assistant, is shorter and structurally simpler than human code
written for the same task. `cotroneo2025human` measures this at the largest scale, 507,044
functions, and finds AI implementations of the same docstrings average 6.75 fewer lines of
code and 1.66 lower cyclomatic complexity than the human originals, averaged over Python
and Java. `borg2026echoes` sees the same direction in its Phase 1 code analysis, where
AI-assisted participants produced far fewer PMD cyclomatic-complexity violations, though
roughly three times as many added lines and more style violations. `santamolison2025llm`
adds a reliability dimension: in isolated benchmark tasks, GPT-4o solutions carry far fewer
SonarQube bugs than human solutions, although its code smell results are mixed and level
dependent.

At project level, and over time, the picture changes. `he2025speed` estimates that
adopting Cursor raises static analysis warnings by 30.26% and code complexity by 41.64% in
open-source repositories, effects that persist beyond the first months. That quality
estimate, however, depends on the estimator: under Callaway and Sant'Anna the same
outcomes turn negative and non-significant. `borg2026echoes`, the only randomised trial,
finds no downstream difference at all: code from AI-assisted developers was no slower to
evolve, scored the same on CodeHealth, and reached the same coverage. Both the complexity
rise and the null result come with caveats, an internally inconsistent figure and a 80%-power
threshold of d = 0.66 respectively, so the project-level question is genuinely open, which is
what RQ1 and RQ2 answer for Python student repositories.

Where the field stops: every study either generates the AI code in isolation
(`cotroneo2025human`, `santamolison2025llm`) or observes professional developers on a
single task or window (`he2025speed`, `borg2026echoes`). None measures the thesis's
structural suite (lines of code, cyclomatic complexity, Halstead effort, Maintainability
Index) on real, multi-developer Python repositories across an adoption boundary, and none
compares more than two groups with a corrected nonparametric test.

## Key papers

| Key | Contribution | Weight |
|---|---|---|
| `he2025speed` | Difference-in-differences on 806 Cursor-adopting repositories: +30.26% warnings, +41.64% complexity after adoption, quality effect estimator-dependent | CRITICAL |
| `cotroneo2025human` | Largest function-level comparison: AI code shorter and simpler (NLOC gap 6.75, CCN gap 1.66), defect profile shifted, no statistical tests | HIGH |
| `santamolison2025llm` | GPT-4o vs human on APPS Python: far fewer bugs (odds ratios at most 0.019), mixed smells; the precedent for Mann-Whitney U with Cliff's delta | HIGH |
| `borg2026echoes` | Java randomised trial: no downstream maintainability difference; Phase 1 shows fewer complexity violations but more volume and style issues; reads nulls as evidence against large effects | HIGH |

## Consensus

| Finding | Papers | Confidence |
|---|---|---|
| Code written by or with AI is shorter and structurally simpler at function level (lower cyclomatic complexity, fewer lines) | `cotroneo2025human`, `borg2026echoes` | high |
| The violation profile shifts rather than shrinks: fewer complexity and maintainability-rule hits, more style, unused-construct and volume issues | `cotroneo2025human`, `borg2026echoes`, `santamolison2025llm` (smell odds ratio 3.57 at introductory level) | medium |
| In isolated benchmark settings AI code has far fewer reliability bugs than human code | `santamolison2025llm`, `cotroneo2025human` (Python ChatGPT 38.75% vs human 55.47% defective) | medium |
| Function-level simplicity does not automatically mean project-level simplicity; the two levels point in different directions | `he2025speed`, `borg2026echoes` | medium |

## Contradictions

| Issue | Position A | Position B | This thesis |
|---|---|---|---|
| Does AI adoption degrade code quality over time? | `he2025speed`: +30.26% warnings, +41.64% complexity, persisting months after adoption | `borg2026echoes`: null downstream effect on completion time (p = 0.56), CodeHealth (p = 0.24) and coverage (p = 0.49) | RQ1 measures repository-level metrics on real repositories, the closer analogue of `he2025speed`, but the thesis treats the direction as open, since `he2025speed`'s quality effect loses significance under the Callaway and Sant'Anna estimator (−10.49%, −3.80%) and `borg2026echoes` is the only randomised design |
| Why AI code looks simpler | `cotroneo2025human`: models "prioritize generating compact code", a property of the code itself | `borg2026echoes`: AI-assisted developers simply write more (642.74 vs 216.41 mean added lines), so volume can dilute per-file scores | The thesis cannot separate these on cohort data; it reports both size and complexity metrics so a volume-driven shift is visible in RQ1 |
| Do AI solutions have fewer bugs? | `santamolison2025llm`: every bug odds ratio at most 0.019, p < 0.001 | `cotroneo2025human`: in Python, DeepSeek (60.96%) and Qwen (62.48%) are more defect-prone than humans (55.47%) | Both are benchmark or generated-code settings with no developer in the loop; neither transfers directly to student projects, and the thesis does not measure defects, only structure |

## Gaps

| Gap | Which RQ it opens |
|---|---|
| No study computes the thesis's metric suite (LOC, cyclomatic complexity, Halstead effort, Maintainability Index) on real multi-developer Python repositories spanning the adoption boundary; `cotroneo2025human` has the metrics but generated code, `borg2026echoes` has real developers but Java and no structural suite, `he2025speed` has repositories but SonarQube warnings and cognitive complexity | RQ1 |
| No study compares three era-groups with an omnibus test plus a multiple-comparison correction; precedents stop at pairwise tests without correction (`santamolison2025llm`, `borg2026echoes`) or no tests at all (`cotroneo2025human`) | RQ2 |
| No study covers student code with unobserved, mixed tool use; every paper fixes the tool (`he2025speed`: Cursor), the model (`santamolison2025llm`: GPT-4o), or the language (`borg2026echoes`: Java) | RQ1, RQ2 |
| No paper reports effect sizes and power reasoning alongside a multi-group comparison; `borg2026echoes` shows how to read a null as "no large effect" but only for two groups | RQ2 |

## Adopt, adapt, avoid

**Adopt:** the statistical design of `santamolison2025llm`, Mann-Whitney U with Cliff's delta
under the Romano et al. thresholds, extended with the Kruskal-Wallis omnibus test and the
Holm correction that paper omits; and `borg2026echoes`'s practice of pairing tests with a
power statement, so a null in RQ2 is reported as evidence against large effects, with the
detectable effect size named.

**Adapt:** the adoption-date logic of `he2025speed`, which dates treatment per repository
from committed configuration files, into the thesis's cohort-year proxy; cite its velocity
and quality effects as what cohort year might stand in for, always with the estimator
dependence stated, and reuse its warning that quality metrics were designed for
human-written code.

**Avoid:** three citation traps. Do not quote `cotroneo2025human`'s means as statistically
significant differences: the paper runs no test and reports no dispersion. Do not quote
`he2025speed`'s +41.64% complexity effect as settled: it is 9% under the paper's own GMM
model and negative and non-significant under Callaway and Sant'Anna. Do not cite
`borg2026echoes`'s Bayesian CodeHealth gain (+0.10, CrI [+0.02, +0.19]) without naming the
first author's CodeScene conflict of interest and the Java-only scope.

## Draft paragraph

> Studies comparing code written with AI assistance against code written without it point
> in two directions, and the level of analysis explains most of the disagreement. At
> function and task level, AI-produced code is consistently shorter and structurally
> simpler. Cotroneo et al. (2025), comparing 285,249 human Python functions with LLM
> implementations of the same docstrings, find the AI versions on average 6.75 lines
> shorter with cyclomatic complexity 1.66 lower, and trace most human defects to
> complexity and maintainability rules. Borg et al. (2026) observe the same direction in an
> experiment with professional developers: AI-assisted participants produced far fewer
> cyclomatic-complexity violations, though three times as many added lines and more style
> issues, a pattern they summarise as code that "may reduce complexity but add stylistic
> clutter". Santa Molison et al. (2025) add that in isolated benchmark tasks GPT-4o
> solutions carry far fewer reliability bugs than human solutions, with every bug odds
> ratio at most 0.019, though their code smell results are too mixed to set a direction. At
> project level the evidence is contested. He et al. (2026) estimate that adopting Cursor
> raises static analysis warnings by 30.26% and code complexity by 41.64% in open-source
> repositories, but that estimate loses significance under an alternative
> difference-in-differences estimator, while the randomised trial of Borg et al. (2026)
> found no difference in how quickly or easily the next developer could evolve the code,
> a null its authors read as evidence against large effects rather than evidence of no
> effect. None of these studies measures the structural suite used in this thesis, lines of
> code, cyclomatic complexity, Halstead effort and the Maintainability Index, on real
> multi-developer Python repositories spanning the adoption boundary, and none compares
> more than two groups with a corrected nonparametric test. RQ1 and RQ2 fill that gap:
> if cohort year stands in for AI adoption, the function-level findings predict shorter,
> simpler functions within the repositories, while the project-level question, whether
> repository-wide complexity and size rise or fall, remains open and is settled by the
> data.

## Verification

Every load-bearing claim in this file is logged in `lit/insights/verification.md`, rows
V39 to V52. Rows V1 to V38 (from the summaries) already cover several claims reused here;
the new rows cite the fresh grep evidence. Layer 2, a second model, was not needed: every
numeric and textual claim settled by grep against the converted texts. The interpretive
claims (which side the thesis takes, and why) await student sign-off, layer 3.
