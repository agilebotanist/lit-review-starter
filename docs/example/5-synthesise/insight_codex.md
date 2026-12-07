# Section 2.5 — AI vs human code

**Papers:** 4 | **Updated:** 2026-12-07

## Summary

Comparisons of isolated AI-generated functions and benchmark solutions tend to find compact outputs with fewer structural complexity measures or fewer static-analysis defects. In Python and Java functions generated from existing signatures and docstrings, Cotroneo et al. report lower mean lines of code and cyclomatic complexity for the AI systems. Santa Molison et al. find fewer detected bugs in GPT-4o solutions to Python programming problems, but code-smell and fix-effort results vary by prompting strategy and task difficulty. These results set a plausible function-level expectation, but neither study observes developers using assistants in ordinary repositories, and their quality measures do not establish that the generated solutions are functionally equivalent or representative of student projects.

Evidence closer to development practice does not support a single direction. He et al.'s matched difference-in-differences analysis associates Cursor adoption with persistent increases in project-level static-analysis warnings and code complexity, although estimates vary across estimators and the study concerns open-source repositories. Borg et al.'s controlled Java experiment finds no detectable downstream maintainability penalty in its underpowered hand-off trial; its earlier observational phase finds fewer complexity-rule violations alongside greater code volume and more style issues. Taken together, the studies suggest that unit of analysis, tool generation, developer editing, code volume, and evaluation context shape the measured result. For this thesis, the cohort comparison can test whether repository-level Python metrics shifted over time, but the literature does not justify treating any direction as settled or interpreting cohort year as individual AI use.

## Key papers

| Key | Contribution | Weight |
|---|---|---|
| `cotroneo2025human` | Large-scale function comparison with Python lines of code and cyclomatic complexity; no inferential tests. | HIGH |
| `santamolison2025llm` | Python benchmark comparison with statistical tests; bug results favor generated solutions while maintainability indicators are mixed. | HIGH |
| `he2025speed` | Repository-level observational adoption study; reports increases in complexity and static-analysis warnings after Cursor adoption. | HIGH |
| `borg2026echoes` | Controlled Java hand-off experiment with null downstream results and an observational code comparison. | HIGH |

## Consensus

| Finding | Papers | Confidence |
|---|---|---|
| Quality conclusions depend on what is measured: structural complexity, rule violations, functional correctness, and downstream maintainability are distinct outcomes. | `cotroneo2025human`, `santamolison2025llm`, `he2025speed`, `borg2026echoes` | high |
| Results from generated benchmark code cannot by themselves predict the quality of developer-edited code in repositories. | `cotroneo2025human`, `santamolison2025llm`, `he2025speed`, `borg2026echoes` | medium |

## Contradictions

| Issue | Position A | Position B | This thesis |
|---|---|---|---|
| Direction of structural quality change | `cotroneo2025human`: generated functions have lower mean NLOC and cyclomatic complexity than human functions. `borg2026echoes`: AI-assisted solutions have fewer PMD complexity violations in its observational phase. | `he2025speed`: repository-level code complexity increases after Cursor adoption. | Treat these as different levels and settings, not a direct replication conflict. Measure repository-level Python metrics and avoid a directional hypothesis stronger than the evidence supports. |
| Whether AI code is more maintainable | `santamolison2025llm`: fewer detected bugs, but code smells and estimated fix effort vary by task and prompting strategy. | `borg2026echoes`: no detectable downstream maintainability difference in the controlled hand-off trial, with limited power; its observational phase also reports more code volume and style issues. | Separate reliability from structural metrics and interpret null tests with their power and measurement limits. |

## Gaps

| Gap | Which RQ it opens |
|---|---|
| Few studies measure repository-level Python structural metrics across real AI-adoption periods; function-generation benchmarks and Java experiments have limited transfer to student repositories. | RQ1 |
| The available studies use heterogeneous outcomes and designs, so they do not establish whether cohort-year differences in this thesis should be statistically distinguishable. | RQ2 |
| Cohort year is only a proxy for adoption in this study, and individual AI use is unobserved; prior comparisons cannot identify the AI contribution to any observed cohort shift. | RQ1, RQ2 |

## Adopt, adapt, avoid

**Adopt:** report distribution-aware group comparisons and effect sizes, following the comparative designs in `santamolison2025llm` and `borg2026echoes`; include an omnibus test and multiplicity handling appropriate to this thesis.

**Adapt:** use `cotroneo2025human` for a possible function-level expectation of lower size and cyclomatic complexity, but test it against repository-level metrics rather than assuming it transfers directly.

**Avoid:** treating static-analysis findings, bug counts, and maintainability as interchangeable, or describing cohort-year associations as causal effects of AI use.

## Draft paragraph

> Empirical comparisons of AI-generated and human-written code report context-dependent quality differences. In function-level comparisons, AI-generated code has lower mean lines of code and cyclomatic complexity, while a Python benchmark study finds fewer detected bugs but mixed results for code smells and estimated repair effort (`cotroneo2025human`; `santamolison2025llm`). Evidence from development settings is less uniform: a repository-level study associates Cursor adoption with higher static-analysis warnings and code complexity (`he2025speed`), whereas a controlled Java hand-off experiment detects no downstream maintainability difference and its observational phase finds fewer complexity violations but more code volume and style issues (`borg2026echoes`). Differences in tool, task, unit of analysis, and outcome prevent a single quality direction from being assumed. The present study therefore compares repository-level Python metrics across cohorts and interprets cohort year as a proxy for adoption rather than an observed treatment.
