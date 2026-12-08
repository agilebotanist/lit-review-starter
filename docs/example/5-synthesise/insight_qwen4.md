# Section 2.5 — Quality of AI-assisted code compared with human-written code

**Papers:** 4 summarised (`he2025speed`, `cotroneo2025human`, `santamolison2025llm`, `borg2026echoes`) | **Updated:** 2026-12-07

Five further papers are in `status.md` for this section but not yet read (`dakhel2023copilot`,
`liu2024refining`, `nguyen2022copilot`, `yetistiren2022copilot`, `siddiq2022smells`); the
synthesis below rests on the four Tier 1 summaries. It will change if those add a result that
contradicts one of the claims here.

## Summary

The four studies all compare code written with an AI assistant against code written without
one, but not at the same unit of analysis, and that difference decides most of what looks like
disagreement. At the level of the individual function, `cotroneo2025human` compares
507,044 Python and Java functions, each human function paired with three LLM implementations
of the same docstring and signature, and finds AI functions shorter and less complex: on
average 6.75 fewer lines and 1.66 less cyclomatic complexity than the human counterpart
(p. 11). `santamolison2025llm` works at the level of the isolated benchmark solution, comparing
GPT-4o output with APPS solutions under SonarQube, and finds far fewer reliability issues in
AI code (odds ratios for bugs at most 0.019, all p < 0.001, p. 8) alongside a mixed picture for
code smells. At the level of the repository, `he2025speed` estimates what happened to 806
open-source projects after they adopted Cursor and finds a persistent rise in static analysis
warnings (+30.26%) and code complexity (+41.64%) (p. 7, Table 2), with the velocity gain
confined to the first two months. `borg2026echoes` sits between the two: it compares solutions
produced by developers who chose to use an assistant with those who did not, then measures how
hard a second developer finds each solution to evolve.

Where the four agree is narrower than the spread of results suggests. AI code is individually
simpler and more repetitive, and its defects are concentrated in unused constructs, boilerplate
and style rather than in control flow (Cotroneo et al. 2025, p. 1; Borg et al. 2026, p. 47).
AI-assisted work is faster: a median 30.7% shorter completion time in `borg2026echoes` (p. 43)
and a 28.58% rise in lines added per repository-month in `he2025speed` (p. 7). And AI code
carries more volume: `borg2026echoes` reports a mean of 642.74 added lines for AI-assisted
solutions against 216.41 for unassisted ones (p. 31, Table 7). Where they disagree is whether
that combination leaves quality better or worse. The reading offered here is that the
disagreement tracks the unit of analysis, with function-level studies reporting simpler code,
repository-level studies reporting more complexity, and the controlled study reporting neither;
no paper states this comparison, and it is this review's inference, not a result (V59).

None of the four covers what the thesis measures. No paper computes a Halstead measure or the
Maintainability Index; a search for "Halstead" finds no hit in any of the four converted texts,
and the Maintainability Index appears only in `borg2026echoes`, where CodeHealth is presented as
outperforming it (p. 4). No paper runs an omnibus test across more than two groups, and no paper
corrects for multiple comparisons (`borg2026echoes` states that it applied no correction, p. 19).
None observes AI use in the sense the thesis needs: cohort year is a proxy for adoption, and
only `he2025speed` and `borg2026echoes` come near observing it, the first through committed
configuration files, the second through self-reported tool use.

## Key papers

| Key | Contribution | Weight |
|---|---|---|
| `cotroneo2025human` | Largest human versus AI comparison of lines and cyclomatic complexity, Python reported separately; sets the expected direction at function level | HIGH |
| `he2025speed` | Strongest causal evidence at repository level: adoption followed by a lasting rise in warnings and complexity; closest design to a cohort comparison | HIGH |
| `borg2026echoes` | Controlled counter-evidence: no downstream maintainability difference, fewer complexity violations but more volume and style issues in AI-assisted code | HIGH |
| `santamolison2025llm` | Python only, nonparametric tests with effect sizes; the reusable design for RQ2 and a reliability result for RQ1 | HIGH |

## Consensus

| Finding | Papers | Confidence |
|---|---|---|
| Code written by a model is shorter and less complex per function than the human function it replaces | `cotroneo2025human` | medium (means only, no test, V10) |
| AI-assisted solutions are quicker to produce | `borg2026echoes`, `he2025speed` | high (two designs, one controlled, one causal) |
| AI-assisted solutions are longer in aggregate | `borg2026echoes` (mean 642.74 against 216.41 added lines, p. 31), `he2025speed` (+28.58% lines added, p. 7) | medium |
| AI code concentrates its defects in unused constructs, boilerplate and style rather than in control flow | `cotroneo2025human`, `borg2026echoes` | medium |
| Reliability (bugs) is better in AI code than in human benchmark solutions | `santamolison2025llm` | low (one study, benchmark baseline, contaminated) |

## Contradictions

| Issue | Position A | Position B | This thesis |
|---|---|---|---|
| Direction of complexity | `he2025speed`: code complexity rises 41.64% per repository after adoption, and still by about 9% in the GMM model once velocity dynamics are controlled (p. 7, p. 8) | `cotroneo2025human`: AI functions have 1.66 less cyclomatic complexity than human ones (p. 11); `borg2026echoes`: AI-assisted solutions trigger fewer CyclomaticComplexity and NPathComplexity violations (p. 47, p. 48) | Both, at different levels, on this review's reading (V59). The thesis measures repository-level metrics, so the aggregate figures are the relevant ones, but the mechanism has to be stated: `he2025speed` attributes most of the warning increase to a larger code base, and `borg2026echoes` shows the volume that produces it. Expect rising total complexity with unchanged or falling per-function complexity |
| Whether quality degrades at all | `he2025speed`: persistent rise in warnings and complexity, with complexity feeding back into slower future velocity (p. 8) | `borg2026echoes`: no significant difference in completion time, CodeHealth or coverage for the next developer, which the authors read as evidence against large effects rather than for absence (p. 40, p. 62) | Side with `borg2026echoes` on the direction and with `he2025speed` on the mechanism, and say plainly that the two differ in horizon and in unit of analysis. `he2025speed` concedes its quality estimates do not survive the Callaway and Sant'Anna estimator (p. 16), which weakens the strong claim |
| More or fewer defects in AI code | `santamolison2025llm`: bug odds at most 0.019 against human solutions (p. 8) | `cotroneo2025human`: defective samples 38.75% for ChatGPT against 55.47% for humans in Python, but 60.96% and 62.48% for DeepSeek and Qwen (p. 7) | Cite neither as an expectation for RQ1. Both compare a model's output with an unedited human baseline, and `cotroneo2025human` shows the result flips with the model |
| Whether the numbers in one paper agree | `he2025speed`: +41.64% in Table 2 (p. 7) | `he2025speed`: "25.1%, Table 2" (p. 10) and "25% ... (Table 3)" (p. 11) | Report the table value and note the inconsistency, as the summary already does |

## Gaps

| Gap | Which RQ it opens |
|---|---|
| No study compares repository-level Python structural metrics, including Halstead effort and the Maintainability Index, across periods before and after AI assistants became common | RQ1 |
| The one repository-level study measures SonarQube warnings and cognitive complexity, not the metric suite the thesis uses, and its estimator disagreement is unresolved | RQ1 |
| No study tests actual individual AI use against a cohort variable, so cohort year is an untested proxy | RQ2 |
| No study in the set applies an omnibus nonparametric test across three groups or a correction for multiple comparisons | RQ2 |
| No study uses student repositories, where the quality of the human baseline is not competitive-programming code or mature open-source code | RQ1 |

## Adopt, adapt, avoid

**Adopt:** the Mann-Whitney U test with Cliff's delta and the Romano et al. thresholds from
`santamolison2025llm` (p. 5), the only design in the set that compares more than a mean; add
the Holm correction the paper omits.
**Adapt:** the power analysis and the null-result wording from `borg2026echoes` (p. 19, p. 62):
report the smallest effect the cohort sample could detect, and describe a null result as evidence
against large effects. The effect-size thresholds do not transfer as they stand, because the
thesis compares three cohorts rather than two groups.
**Avoid:** the means-only comparison of `cotroneo2025human` (no dispersion, no test, V10); the
benchmark quality claims of `santamolison2025llm`, whose human baseline was written for
correctness rather than quality and whose questions may be in the model's training data; and
CodeHealth from `borg2026echoes`, a vendor metric whose maker employs the first author (p. 66)
and which the thesis does not compute in any case.

## Draft paragraph

> Empirical comparisons of AI-assisted and human-written code disagree mainly about the unit of
> analysis. At the level of the individual function, Cotroneo et al. (2025) find that functions
> written by three language models are shorter and less complex than the human functions they
> replace, with an average gap of 6.75 lines and 1.66 in cyclomatic complexity over 507,044
> Python and Java instances, although no statistical test supports the comparison. At the level
> of the repository, He et al. (2026) estimate that adopting an agentic assistant raised static
> analysis warnings by 30.26% and code complexity by 41.64% in 806 open-source projects, while
> the gain in lines added was confined to the first two months after adoption. Borg et al.
> (2026) reconcile part of this difference under controlled conditions: solutions written with an
> assistant triggered fewer complexity violations but added about three times as many lines on
> average (642.74 against 216.41), and a second developer found no significant difference in how
> easily those solutions could be evolved. Read together, these results suggest more code of
> unchanged average complexity rather than simpler code, which would explain how repository-level
> totals can rise while per-function measures fall. No study tests that reading at repository
> level, and `he2025speed` attributes most of its warning increase to a larger code base rather
> than to more complex code per line.
> Santa Molison et al. (2025) add a Python-specific result, that model-generated solutions carry
> far fewer reliability issues than human benchmark solutions, and the statistical design for
> comparing groups, Mann-Whitney U with Cliff's delta. None of the four computes Halstead effort
> or the Maintainability Index on repository-level Python data, and none corrects for multiple
> comparisons across groups, which is the space this study occupies.

Citations in the draft paragraph resolve through `references.bib`: He et al. 2026 is
`he2025speed`, the MSR '26 version of the preprint the topic file calls He et al. 2025.