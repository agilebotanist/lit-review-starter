# Section 2.5 — AI-assisted versus human-written code quality

**Papers:** 4 | **Updated:** 2026-12-07

## Summary

Evidence does not support one general quality direction for AI code. In paired function-level comparisons, `cotroneo2025human` finds AI-generated Python and Java functions shorter and less complex on average than human functions, while also finding different defect profiles and more vulnerabilities in some categories. `santamolison2025llm` likewise finds fewer detected bugs in GPT-4o solutions to Python programming problems, but code-smell results vary by task difficulty and prompting method. These studies generate isolated solutions or benchmark functions; they do not observe how developers integrate and revise AI output in repositories.

Studies closer to development practice give a more mixed picture. The Java experiment in `borg2026echoes` finds fewer complexity-rule violations in AI-assisted solutions, alongside more surface-level style issues and substantially more code volume, while its randomized hand-off phase finds no clear downstream maintainability difference. At project level, `he2025speed` associates Cursor adoption with higher static-analysis warnings and complexity, but its quality estimates vary across difference-in-differences estimators. Differences in unit of analysis, tool generation, task, language and quality measure plausibly explain why these findings need not agree. For this thesis, they motivate measuring repository-level structural metrics across cohorts while treating cohort year as an indirect proxy, not a direct measure of AI authorship.

## Key papers

| Key | Contribution | Weight |
|---|---|---|
| `cotroneo2025human` | Large generated-versus-human function comparison; Python and structural metrics included, but no inferential testing. | HIGH |
| `santamolison2025llm` | Python benchmark comparison; mixed maintainability signals and a usable nonparametric test precedent. | HIGH |
| `borg2026echoes` | Controlled Java evidence separating code-level observations from downstream evolution. | HIGH |
| `he2025speed` | Longitudinal repository-level Cursor adoption study, with estimator-sensitive quality effects. | MED |

## Consensus

| Finding | Papers | Confidence |
|---|---|---|
| Quality depends on the measure: functional defect, code smell, complexity and repository-level maintainability do not move as one outcome. | `cotroneo2025human`, `santamolison2025llm`, `borg2026echoes`, `he2025speed` | medium |
| Evaluation context matters: benchmark-generated functions and controlled tasks do not directly establish effects in evolving repositories. | `cotroneo2025human`, `santamolison2025llm`, `borg2026echoes`, `he2025speed` | high |

## Contradictions

| Issue | Position A | Position B | This thesis |
|---|---|---|---|
| Direction of structural quality | `cotroneo2025human` reports less function-level complexity in generated code; `borg2026echoes` reports fewer complexity violations in its AI-assisted Java solutions. | `he2025speed` reports higher project-level complexity after Cursor adoption; `santamolison2025llm` finds task-dependent code smells. | Treat these as different estimands and contexts. Compare the thesis's repository metrics by cohort, without assuming generated-function results predict repository-level shifts. |
| Whether AI degrades maintainability | `borg2026echoes` finds no clear downstream difference in its randomized hand-off experiment. | `he2025speed` reports increased warnings and complexity, though its quality estimates depend on estimator choice. | Report the measure and design behind each result; do not claim a settled general effect. |

## Gaps

| Gap | Which RQ it opens |
|---|---|
| Few studies connect Python structural metrics at repository level to changes over successive AI-adoption periods. Function benchmarks and a Cursor-specific adoption study do not directly describe student project cohorts. | RQ1 |
| Existing comparisons use different quality tools and designs; benchmark studies may omit inferential tests, while repository studies use observational adoption proxies. | RQ2 |
| The available literature does not observe individual AI use in the thesis cohorts, so year cannot identify which repositories were AI-assisted. | RQ1, RQ2 |

## Adopt, adapt, avoid

**Adopt:** the explicit separation of structural complexity, defects and maintainability outcomes in `cotroneo2025human` and `borg2026echoes`.

**Adapt:** Mann-Whitney U with Cliff's delta from `santamolison2025llm` as a two-group precedent; use the thesis's planned omnibus and pairwise cohort procedures, including Holm correction, for its three cohorts.

**Avoid:** inferring project-wide quality from isolated generated functions, or describing cohort differences as causal effects of AI use. The thesis observes year, not individual tool use.

## Draft paragraph

> Empirical comparisons of AI-assisted and human-written code report mixed quality outcomes across measures and settings. In function-level and programming-benchmark studies, AI-generated code can show lower structural complexity or fewer detected bugs, while code-smell findings vary with task and generation method (`cotroneo2025human`; `santamolison2025llm`). A controlled Java study found fewer complexity violations in AI-assisted solutions but no clear difference in downstream manual evolution, whereas a longitudinal study of Cursor adoption reported increases in project-level warnings and complexity whose estimates were sensitive to the estimator (`borg2026echoes`; `he2025speed`). These differences caution against transferring results from generated functions directly to repository-level Python metrics. The present study therefore compares structural measures across repository cohorts and interprets cohort year as a proxy for changing AI adoption rather than an observed treatment.
