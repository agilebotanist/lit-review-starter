# Section 2.5: AI vs human code (`aiqa`)

**Papers:** 4 | **Updated:** 2026-12-07

The synthesis uses the four summarised papers. Page numbers refer to the preprints listed in each summary.

## Summary

The four studies point in different directions because they measure different objects. Cotroneo et al. (2025) generated Python and Java functions from a human function's docstring and signature, and found that AI functions were shorter and less branched: human Python functions averaged 12.72 NLOC and a cyclomatic complexity of 3.97, against 4.47 to 6.89 NLOC and 1.84 to 2.47 for the three models (p. 10). Borg et al. (2026) observed a similar pattern in Java, with fewer PMD CyclomaticComplexity and NPathComplexity violations in AI-assisted solutions (p. 48). He et al. (2026) instead measured repositories before and after teams adopted Cursor. They estimated a +41.64% rise in project-level cognitive complexity and +30.26% in static analysis warnings (p. 7), while the velocity gain was confined to the first two months (p. 8). Their quality estimates reverse under a different difference-in-differences estimator (p. 16), so the size of the rise is disputed even though the volume increase is not.

The quality picture is also split. Santa Molison et al. (2025) report very low odds of bugs in GPT-4o solutions relative to human APPS solutions, with odds ratios of 0.008, 0.006 and 0.0005 by difficulty level (p. 8), but their code smell results change sign across levels and models (p. 7 to 8). Cotroneo et al. (2025) find that human Python code carries more maintainability issues while AI code carries more unused constructs and hardcoded debugging (p. 1). Borg et al. (2026) found no detectable effect of prior AI assistance on the next developer's completion time or CodeHealth in a randomised Java hand-off (p. 32, p. 40), and they read that null as evidence against large effects rather than proof of no effect (p. 62).

What stops here is the object of this thesis. None of the four studies measures repository-level Python metrics across naturally occurring cohorts of student projects, and none tests a year-over-year change with the metric suite in section 2.2. The generated-code studies omit developer editing; the repository study is observational and estimator-sensitive; the controlled study is Java-only and uses a commercial smell score. The section therefore supports a hypothesis and a method, not a single expected number.

## Key papers

| Key | Contribution | Weight |
|---|---|---|
| `he2025speed` | Staggered difference-in-differences on 806 Cursor-adopting GitHub repositories against 1,380 matched controls (p. 2, p. 4); project-level volume and quality effects with contested quality estimates | HIGH |
| `cotroneo2025human` | 507,044 generated and human functions in Python and Java with NLOC and cyclomatic complexity reported by language (p. 7, p. 10) | HIGH |
| `santamolison2025llm` | Python benchmark comparison with Mann-Whitney U, Cliff's delta and odds ratios (p. 5, p. 8) | HIGH |
| `borg2026echoes` | Preregistered two-phase experiment with a randomised hand-off, Wilcoxon rank-sum, Cliff's delta and a power analysis (p. 19, p. 32) | HIGH |

## Consensus

| Finding | Papers | Confidence |
|---|---|---|
| AI code in isolation is shorter and less branched at function level | `cotroneo2025human` (p. 10), `borg2026echoes` (p. 48) | medium |
| AI assistance increases the amount of code produced | `he2025speed` (p. 7), `borg2026echoes` (p. 31) | medium |
| Reliability findings for AI code do not transfer directly to structural quality or to real projects | `santamolison2025llm` (p. 8 to 9), `cotroneo2025human` (p. 1), `he2025speed` (p. 7) | medium |
| Nonparametric tests with an effect size are the appropriate precedent for two-group comparisons in this review | `santamolison2025llm` (p. 5), `borg2026echoes` (p. 19) | high |

## Contradictions

| Issue | Position A | Position B | This thesis |
|---|---|---|---|
| Direction of complexity change | `cotroneo2025human`: AI Python functions have lower mean CCN, 1.84 to 2.47 against 3.97 for human functions (p. 10) | `he2025speed`: repository cognitive complexity rises +41.64% after Cursor adoption (p. 7), but the estimate is −3.80% and non-significant under Callaway and Sant'Anna (p. 16) | Expect a possible divergence by unit of analysis. Test repository-level metrics, and report code volume alongside complexity so that a size effect is not read as a structural gain or loss |
| Reliability versus maintainability | `santamolison2025llm`: GPT-4o solutions have far lower bug odds than human solutions (p. 8) | `he2025speed`: adopted projects accumulate more warnings and complexity (p. 7); `borg2026echoes`: fewer algorithmic PMD violations but more style issues (p. 47 to 48) | Treat bug counts, rule violations and structural metrics as separate outcomes. No claim about one licenses a claim about the others |
| Downstream maintainability | `borg2026echoes`: no significant difference in completion time or CodeHealth (p. 32, p. 40) | `he2025speed`: rising complexity is described as a lasting complexity debt (p. 10) | Read `borg2026echoes` as evidence against large effects in a Java experiment, not as evidence that Python student repositories cannot differ. Its CodeHealth is a size-weighted smell score (p. 4), not the thesis metric suite |

## Gaps

| Gap | Which RQ it opens |
|---|---|
| No repository-level comparison of Python projects from 2024, 2025 and 2026 with cyclomatic complexity, Halstead effort and Maintainability Index | RQ1 |
| No study uses cohort year as a proxy for AI adoption while observing whether individual developers used a tool | RQ1, O2 |
| No study reconciles function-level complexity reductions with project-level complexity increases in Python repositories | RQ1 |
| None of the four group comparisons applies an omnibus test together with a multiple-comparison correction; `santamolison2025llm` runs many pairwise tests without correction (p. 8) and `borg2026echoes` states that it applied none (p. 19) | RQ2 |
| No downstream maintainability evidence for Python, and no evidence from student repositories | RQ1, RQ2 |

## Adopt, adapt, avoid

**Adopt:** Mann-Whitney U with Cliff's delta from `santamolison2025llm` (p. 5), and the a priori power analysis plus the "evidence against large effects" wording from `borg2026echoes` (p. 19, p. 62). Both transfer to a cohort comparison with small or unequal groups.

**Adapt:** the function-level direction from `cotroneo2025human` (p. 10) into a hypothesis about student repositories, without taking its means as effect sizes, because the AI functions were produced in isolation from a docstring and signature (p. 6). Adapt the volume-aware reading of `he2025speed` (p. 7) by reporting LOC or size next to each structural metric.

**Avoid:** treating SonarQube bug odds as structural quality (`santamolison2025llm`, p. 8); citing the +41.64% complexity rise as a settled causal magnitude when the estimator changes its sign (`he2025speed`, p. 16); carrying over the Bayesian CodeHealth gain from `borg2026echoes` (p. 40) without its Java-only scope and the first author's employment by CodeScene (p. 66).

## Draft paragraph

> Empirical comparisons of AI-assisted and human-written code give a divided expectation for repository-level Python metrics. At function level, AI code tends to be shorter and less branched: Cotroneo et al. (2025) report a mean cyclomatic complexity of 3.97 in human Python functions against 1.84 to 2.47 in AI-generated functions, and Borg et al. (2026) find fewer PMD complexity violations in AI-assisted Java solutions. At repository level, He et al. (2026) estimate a 41.64% rise in SonarQube cognitive complexity after Cursor adoption, together with a 30.26% rise in static analysis warnings, but the quality estimates change sign under an alternative difference-in-differences estimator, so the magnitude is uncertain. In a randomised hand-off experiment, Borg et al. (2026) found no detectable loss of downstream maintainability in Java, which they interpret as evidence against large effects rather than proof of no effect. For Python benchmark solutions, Santa Molison et al. (2025) report far lower odds of bugs in GPT-4o solutions than in human solutions, while their code smell results are mixed. These studies do not measure student Python repositories observed across cohorts and compared with size, complexity, Halstead effort and Maintainability Index. They do supply the tests and the caution. Mann-Whitney U with Cliff's delta follows the nonparametric precedent in these papers; the thesis adds an omnibus Kruskal-Wallis test and a Holm correction. The contradictory complexity directions require reporting volume and complexity together rather than reading a single metric as quality.
