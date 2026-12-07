# Section 2.5: AI vs human code

**Papers:** 4 | **Updated:** 2026-12-07

## Summary

Four studies compare AI-assisted or AI-generated code with human-written code. They agree
on the direction at the unit level and disagree at the repository level. The largest study
compares 507,044 Python and Java functions and finds that AI functions are shorter and less
cyclomatic-complex than the human functions they were generated from (p. 6 to 7), with
average gaps of 6.75 lines of code and 1.66 cyclomatic-complexity points (p. 11). In an
observational phase of a Java trial, AI-assisted solutions carry fewer PMD
cyclomatic-complexity violations than unassisted ones (p. 48), although the next developer
found no difference in how hard the code was to evolve (p. 32). A Python
benchmark comparison reports far fewer bug-rule violations in zero-shot GPT-4o solutions
than in human solutions, with odds ratios below 0.01, but it measures no structural metrics
(p. 8).

At the repository level the picture changes. A difference-in-differences study of Cursor
adoption finds a persistent rise in static-analysis warnings and cognitive complexity after
adoption (p. 7), although the complexity estimate is sensitive to the estimator (p. 15 to
16) and the velocity gain is confined to the first two months (p. 8). The disagreement is
partly one of unit of analysis, because function-level and file-level comparisons measure
code a model writes in isolation while repository-level studies measure accumulated output
in real projects, and partly one of design, because the only controlled experiment is
Java-only and underpowered for small effects (p. 19) and the only repository study is
observational.

For RQ1 the literature therefore supplies a prior and a warning. The prior is that AI code
is simpler at the unit level; the warning is that this prior does not carry automatically to
repository metrics. For RQ2 it supplies one reusable nonparametric design and no omnibus
test or multiple-comparison correction to reuse.

## Key papers

| Key | Contribution | Weight |
|---|---|---|
| `cotroneo2025human` | Largest function-level comparison of NLOC and cyclomatic complexity, Python and Java; sets the unit-level expected direction | HIGH |
| `santamolison2025llm` | Python AI vs human comparison with odds ratios and Mann-Whitney U plus Cliff's delta; reliability result for RQ1, test design for RQ2 | HIGH |
| `borg2026echoes` | Controlled Java trial of downstream maintainability; fewer complexity violations but no loss of evolvability; power reasoning for null results | HIGH |
| `he2025speed` | Repository-level difference-in-differences on Cursor adoption; project-level complexity rises, with estimator caveats | HIGH |

## Consensus

| Finding | Papers | Confidence |
|---|---|---|
| AI-generated functions are shorter and less cyclomatic-complex than the human functions they replace | `cotroneo2025human`, `borg2026echoes` | high |
| AI code has fewer functional or reliability rule violations | `santamolison2025llm`, `borg2026echoes` | medium |
| The remaining quality problems in AI code are mostly stylistic or unused-construct issues rather than deep structural faults | `cotroneo2025human`, `santamolison2025llm`, `borg2026echoes` | medium |

The two `borg2026echoes` findings above come from different phases. The complexity comparison
is observational, because Phase 1 participants chose their condition and the AI group held
more Java beginners (p. 11, p. 16); the authors call Phase 1 observational and not
supporting causal claims (p. 43). The maintainability result is the randomised Phase 2.

## Contradictions

| Issue | Position A | Position B | This thesis |
|---|---|---|---|
| Direction of the complexity effect | `cotroneo2025human`: AI functions are shorter and less complex at function level; `borg2026echoes`: fewer PMD complexity violations at file level | `he2025speed`: repository complexity rises 41.64% after Cursor adoption | Treat the unit of analysis as the explanation and report both. RQ1 measures repositories, so the function-level expectation must be defended rather than assumed |
| Does AI assistance harm maintainability | `he2025speed`: warnings and complexity persist after adoption | `borg2026echoes`: no downstream difference in completion time, CodeHealth or coverage | Unsettled. The controlled result is Java-only and underpowered, the observational result is estimator-dependent, so report the sign as uncertain |

## Gaps

| Gap | Which RQ it opens |
|---|---|
| No study measures the full repository-level suite (LOC, cyclomatic complexity, Halstead effort, Maintainability Index) on real cohort years that differ in AI adoption | RQ1 |
| No study applies an omnibus nonparametric test with a multiple-comparison correction across three or more groups | RQ2 |

## Adopt, adapt, avoid

**Adopt:** the nonparametric design of `santamolison2025llm` (Mann-Whitney U with Cliff's
delta and Romano et al. thresholds, p. 5) for the pairwise cohort comparisons in RQ2, and
the power reasoning of `borg2026echoes` (p. 19) for reading a null cohort result.

**Adopt:** the function-level expected direction from `cotroneo2025human` (p. 11) as an
explicit hypothesis rather than an assumption.

**Adapt:** lift the comparison of `cotroneo2025human` from isolated functions to repository
snapshots, and state that the missing repository context (p. 6) may inflate part of the
observed gap.

**Adapt:** use cohort year as an adoption proxy in the spirit of the adoption-date design of
`he2025speed`, but with a cross-section rather than a difference-in-differences estimator,
so no causal claim is made.

**Avoid:** citing the +41.64% complexity effect of `he2025speed` without its estimator
disagreement (p. 15 to 16), and citing the Bayesian CodeHealth gain of `borg2026echoes`
without the CodeScene conflict of interest (p. 66).

## Draft paragraph

> Empirical comparisons of AI-assisted and human-written code point in different directions
> depending on what is measured. At the function level, the largest comparison to date finds
> that AI-generated Python and Java functions are shorter and less cyclomatic-complex than
> the human functions they were generated from, by 6.75 lines of code and 1.66 complexity
> points on average [cotroneo2025human], and a controlled Java trial reports fewer PMD
> cyclomatic-complexity violations in AI-assisted solutions [borg2026echoes]. On
> reliability, a Python benchmark study finds far fewer bug-rule violations in zero-shot AI
> solutions than in human ones, with odds ratios below 0.01, although its code-smell results
> are mixed [santamolison2025llm]. At the repository level the direction reverses: adopting
> the Cursor assistant is followed by a persistent increase in static-analysis warnings and
> cognitive complexity, but that estimate depends on the difference-in-differences
> estimator [he2025speed]. For RQ1 this means the expected direction is a function of the
> unit of analysis, and the function-level prior cannot be carried into a repository
> comparison without argument. For RQ2, only [santamolison2025llm] offers a directly
> reusable nonparametric design, and none of the studies corrects for multiple comparisons.
