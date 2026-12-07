# Section 2.5 — AI vs human code

**Papers:** 4 | **Updated:** 2026-12-07

## Summary

Four studies compare code written with AI assistance against code written without it, and they agree on one point and disagree on the rest. What they agree on is the direction at the level of the individual function: AI-generated functions are shorter, with lower cyclomatic complexity, than human-written functions for the same task (cotroneo2025human), and LLM-generated Python solutions carry far fewer reliability findings than human ones on a benchmark (santamolison2025llm). What they disagree on is what happens at the level of the project and of the developer. He et al. observe that Cursor adoption in open-source repositories was followed by a persistent rise in static analysis warnings and code complexity, even though velocity gains were transient (he2025speed). Borg et al., under controlled conditions with a second developer evolving the code, find no large difference in completion time, perceived productivity, CodeHealth or coverage, and their Phase 1 code analysis shows fewer complexity violations but more volume and style issues in AI-assisted solutions (borg2026echoes).

The pattern across the four papers is a granularity effect. Studies that compare isolated, generated functions against human baselines find AI code simpler. Studies that observe real repositories after AI adoption find more warnings and more complexity, though the causal estimate for complexity is estimator-dependent (he2025speed reports +41.64% with the Borusyak imputation estimator and -3.80%, not significant, with Callaway and Sant'Anna). The one controlled experiment finds no large effect either way, with 80% power only for effects of about d = 0.66. None of the four studies measures the metrics this thesis uses (Maintainability Index, Halstead, and cohort-level repository metrics) on Python projects, and none uses a cohort or year design. The literature therefore sets an expectation for RQ1 (AI-assisted code, measured naively, looks simpler per function and messier per repository) but cannot settle it, and it gives RQ2 a precedent for design (Mann-Whitney U with Cliff's delta, Wilcoxon rank-sum, power analysis) rather than a result.

## Key papers

| Key | Contribution | Weight |
|---|---|---|
| `cotroneo2025human` | Largest direct comparison (507,044 functions, Python and Java): AI code shorter, lower CCN, different defect profile | HIGH |
| `he2025speed` | Only causal, project-level evidence: Cursor adoption raises warnings and complexity, velocity gains transient | HIGH |
| `santamolison2025llm` | Only nonparametric AI vs human comparison with effect sizes; Mann-Whitney U and Cliff's delta | HIGH |
| `borg2026echoes` | Only controlled experiment with a downstream maintainer; null result with a power analysis | HIGH |

## Consensus

| Finding | Papers | Confidence |
|---|---|---|
| AI-generated functions are shorter and simpler than human-written ones for the same task | `cotroneo2025human`, `santamolison2025llm` | high |
| AI-assisted work adds volume and surface-level issues more than it degrades file-level maintainability | `borg2026echoes`, `he2025speed`, `cotroneo2025human` | medium |
| AI code shows fewer reliability defects than human code in benchmark settings | `santamolison2025llm` | medium |
| Project-level complexity and warning counts rise after real-world AI adoption | `he2025speed` | low (estimator-dependent) |

## Contradictions

| Issue | Position A | Position B | This thesis |
|---|---|---|---|
| Does AI raise or lower code complexity? | `cotroneo2025human`: AI functions have lower CCN (means 1.84 to 2.47 vs 3.97 human in Python) | `he2025speed`: complexity +41.64% after Cursor adoption (Borusyak), but -3.80% and not significant with Callaway and Sant'Anna | Both, at different granularities. The thesis measures repository-level metrics, so the project-level finding is the relevant expectation, reported with its estimator caveat |
| Does AI degrade maintainability? | `he2025speed`: persistent increase in warnings and complexity | `borg2026echoes`: no difference in CodeHealth (p = 0.24), coverage, or completion time (p = 0.56) after AI-assisted development | Side with `borg2026echoes` for size of effect, with `he2025speed` for direction of drift; both agree the effect is not a collapse |
| Is AI code more reliable? | `santamolison2025llm`: blocker bugs in AI code are rare (odds ratios at most 0.019) | `cotroneo2025human`: AI code is more prone to unused constructs and hardcoded debugging; human code has more maintainability issues but the defect comparison is mixed | Report both; neither measures what the thesis measures |
| Benchmark code vs real projects | `santamolison2025llm`: human baseline is competition code "prepared to be correct in the first place" (p. 9) | `he2025speed` and `borg2026echoes`: real or realistic development settings | Weight the field and repository studies over the benchmark study when forming the RQ1 expectation |

## Gaps

| Gap | Which RQ it opens |
|---|---|
| No study compares cohorts of student repositories year over year; all evidence is single-period or pre/post within one adoption event | RQ1, RQ2 |
| No study reports Maintainability Index or Halstead measures for AI vs human code; `borg2026echoes` uses CodeHealth, `cotroneo2025human` uses NLOC/CCN/tokens, `santamolison2025llm` uses SonarQube rules, `he2025speed` uses SonarQube cognitive complexity | RQ1 |
| The Python-specific causal evidence is thin: `he2025speed` is mostly TypeScript and JavaScript (118 of 806 repositories are Python) and no Python project-level comparison exists | RQ1 |
| No shared effect-size scale for cohort comparisons; only `santamolison2025llm` and `borg2026echoes` report effect sizes with nonparametric tests | RQ2 |
| Estimator dependence of the one causal study is unresolved; Callaway and Sant'Anna reverses the quality sign | RQ2 |

## Adopt, adapt, avoid

**Adopt:** the statistical design of `santamolison2025llm` (Mann-Whitney U with Cliff's delta and the Romano et al. thresholds) and the power reasoning of `borg2026echoes` (state what effect size the study can detect, and read nulls as "no large effect") for RQ2, adding the Holm correction both papers omit.
**Adapt:** `he2025speed`'s before/after design into a three-cohort comparison, reporting results under at least two specifications, because its complexity effect changed sign across estimators.
**Avoid:** `santamolison2025llm`'s uncorrected pairwise testing; `cotroneo2025human`'s mean-only comparison of skewed metrics without a test; `he2025speed`'s abstract-level "quality decreased" claim without the estimator caveat; any claim that AI code is simply "better" or "worse".

## Draft paragraph

> Empirical comparisons of AI-assisted and human-written code span three designs, and they do not tell one story. At the level of isolated functions, AI-generated code is consistently shorter and structurally simpler than human-written code for the same task. In a study of 507,044 Python and Java functions, Cotroneo et al. report that AI functions average 4.47 to 6.89 lines and 1.84 to 2.47 cyclomatic complexity against 12.72 lines and 3.97 for human Python functions (cotroneo2025human). Santa Molison et al. find that GPT-4o solutions to APPS benchmark problems carry far fewer blocker bugs than human ones, with odds ratios at or below 0.019 (santamolison2025llm). At the level of repositories, the picture inverts. He et al. use a staggered difference-in-differences design over 806 Cursor-adopting repositories and report a 41.64% increase in code complexity and a 30.26% increase in static analysis warnings after adoption, while velocity gains are confined to the first two months (he2025speed). That estimate is fragile: under the Callaway and Sant'Anna estimator the complexity effect is -3.80% and not significant, so the authors urge caution. The controlled evidence sits between these results. In a preregistered two-phase experiment, Borg et al. found no large difference in completion time (p = 0.56), perceived productivity, CodeHealth or test coverage when a second developer evolved AI-assisted versus unassisted code, though AI-assisted solutions added far more code and showed fewer complexity violations and more style issues (borg2026echoes). Three gaps follow for this thesis. No study compares cohorts of repositories across years, none reports Maintainability Index or Halstead measures for AI and human code, and the Python-specific causal evidence is thin. The literature therefore supports an expectation, not a conclusion: if AI adoption shows up in the 2024 to 2026 cohorts, repository-level complexity and warning counts may rise even as function-level metrics fall, and the comparison must be tested, not assumed. For the comparison itself, the section adopts the nonparametric design of Santa Molison et al. (Mann-Whitney U with Cliff's delta) with the multiple-comparison correction it omits, and the power-aware reading of null results from Borg et al.
