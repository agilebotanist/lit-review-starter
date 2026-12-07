# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu |
| Venue | MSR '26 (23rd International Conference on Mining Software Repositories), April 2026; preprint arXiv:2511.04427v3 |
| Rank | A* (CORE, MSR) |
| Citations | Not checked (preprint, January 2026 version) |
| Section | Pending, `topic.md` section map not yet filled |
| Tier | 1 |

## Contribution

The paper estimates the causal effect of adopting an agentic coding assistant, Cursor, on project-level development velocity and code quality in open-source repositories (p. 1). The authors use the presence of `.cursorrules` files in git history as a dated adoption signal, then run a difference-in-differences design with staggered adoption against propensity-score-matched never-adopters (p. 2). It is the first study, to the authors' knowledge, to measure project-level quality outcomes after agentic tool adoption rather than task-level or single-pull-request outcomes (p. 3).

## Relevance

Relevance is pending: `lit/topic.md` still holds placeholders, so the thesis has no defined relevance dimensions to score against.

| Dimension 1 | Dimension 2 | Dimension 3 | Dimension 4 | Total |
|:---:|:---:|:---:|:---:|:---:|
| pending | pending | pending | pending | n/a |

**Verdict:** PENDING

The paper is a candidate for any section on the productivity and quality effects of AI coding agents, because it reports both a velocity gain and a persistent quality cost in the same longitudinal dataset (pp. 2, 7). Section assignment and scoring wait on the section map.

## Method and validation

- **Type:** observational quasi-experiment (difference-in-differences with staggered adoption, plus dynamic panel GMM).
- **Validation:** three DiD estimators compared, plus robustness subsets by usage intensity, activity level, language, adoption cohort, and other-tool contamination (pp. 8, 16-17).
- **Subjects or dataset:** 806 GitHub repositories that committed Cursor configuration files, adoption dates from January 2024 to March 2025, against a matched control group of never-adopters (p. 4). Monthly panel from January 2024 to August 2025, at least six months before and after adoption; the main setting has 801 treated and 1,172 control repositories, 21,699 observations (p. 17).
- **Metrics:** velocity from commits and lines added; quality from SonarQube static analysis warnings, duplicate line density, and cognitive code complexity (p. 5).
- **Evidence:** effect estimates with cluster-robust Wald pre-trend tests (p. 8), GMM models that pass Sargan and AR(2) tests (p. 8), and a warning taxonomy built from 195,010 warnings across 933 rules (p. 18). The causal claim rests on the parallel trend assumption, which the paper tests but cannot verify (p. 6).

## Findings

| Finding | Value or detail |
|---|---|
| Cursor adoption raises lines added | +28.58% average treatment effect (p. 7) |
| The velocity gain is short-lived | Significant only in the first two months: +55.4% commits and +281.3% lines added in month one, +14.5% and +48.4% in month two (p. 8) |
| Static analysis warnings rise | +30.26% and persistent beyond the adoption window (pp. 7-8) |
| Code complexity rises | +41.64% and persistent (pp. 7-8) |
| Duplicate line density | +7.03% in Table 2 but described as insignificant in the text (pp. 7-8) |
| Quality degrades future velocity | A 100% rise in complexity cuts lines added by 64.5%; a 100% rise in warnings cuts it by 50.3% (p. 8) |
| The gains cancel out | The Cursor velocity gain would be erased by roughly a 5x rise in warnings or a 3x rise in complexity (p. 8) |
| Complexity rises even at equal velocity | Cursor adoption adds a 9% baseline complexity increase after controlling for codebase growth (p. 8) |
| Warning growth is broad | 16 of 20 warning categories increase; largest are naming conventions +21.32, code hygiene +16.15, code complexity +15.34, code style +14.76 per repository-month (p. 18) |
| Real defects also rise | Logic errors +2.09 and security +1.98 per repository-month; API usage -4.35 and concurrency -1.95 fall (p. 18) |
| Effects are stronger with real usage | Quality effects amplify in repositories with sustained configuration changes and dominant contributor adoption (p. 9) |
| Results hold across languages and cohorts | Qualitatively consistent for JavaScript/TypeScript, Python and Go, and before/after the agent release (pp. 16-17) |

## Quotes

> "We find that the adoption of Cursor leads to a statistically significant, large, but transient increase in project-level development velocity, along with a substantial and persistent increase in static analysis warnings and code complexity." (p. 1)

> "Projects experience 3-5x increases in lines added in the first adoption month, but gains dissipate after two months." (p. 2)

> "The only significant development velocity gain is in the first two months post Cursor adoption." (p. 8)

> "That code complexity increases even after accounting for velocity dynamics (Table3) gives strong evidence that code generated with Cursor in our study sample is inherently more complex than human-written code." (p. 10)

> "Without such adaptations, the initial productivity surge may accelerate the project toward an unmaintainable end state." (p. 11)

## Limitations and threats

The authors list five internal threats: adoption is observed only through committed configuration files, usage intensity and persistence are unknown, model and version heterogeneity is unmeasured, matching leaves unobserved confounders, and both groups may use other AI tools (p. 7). They also restrict external validity to open-source projects, three dominant languages, and a period of rapid tool change (p. 7). Their estimates are intent-to-treat effects, not effects of heavy use (p. 7).

Three weaknesses are visible in the text itself. First, the reported complexity effect is inconsistent: Table 2 gives +41.64% (p. 7) while the discussion cites "25.1%" and "25%" twice (p. 11). Second, the commit effect is marked significant in Table 2 but the text says there is no significant effect on commit volume (pp. 7-8). Third, the control group is described as 1,380 repositories (p. 2) but Table 7 reports 1,172 controls and 801 treated repositories (p. 17). The alternative estimators also disagree on quality: Callaway and Sant'Anna give negative, insignificant estimates for warnings and complexity, which the authors attribute to small cohorts and weaker covariate adjustment (p. 16). Anyone citing the quality numbers should carry that disagreement with them.

## Takeaway

Adapt rather than adopt: use this paper as the longitudinal evidence that agentic assistants buy velocity at a quality cost, and pair it with the three-estimator caveat when quoting the size of that cost.

## Snowball

**Backward:** `becker2025measuring` (controlled study finding no speedup for experienced developers, p. 2), `watanabe2025agentic` (567 Claude Code pull requests, p. 2), `borusyak2024revisiting` (imputation estimator, p. 6), `callaway2021difference` (alternative estimator, p. 6), `yeverechyahu2024impact` (closest prior project-level DiD, p. 3), `besker2018technical` and `cheng2022improves` (technical debt slows velocity, p. 6), `peng2023impact` (Copilot task-time gain, p. 3). Keys are proposed, not yet in `references.bib`.

**Forward:** not yet checked (2026-12-07).
