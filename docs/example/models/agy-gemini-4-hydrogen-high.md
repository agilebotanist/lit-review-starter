# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu |
| Venue | 23rd International Conference on Mining Software Repositories (MSR '26), 2026 (also arXiv:2511.04427v3) |
| Rank | pending (not stated in converted text) |
| Citations | pending (not stated in converted text) |
| Section | pending |
| Tier | 1 |

## Contribution

This paper provides a large-scale longitudinal causal evaluation of how adopting an LLM agent assistant (Cursor) affects project-level development velocity and code quality in open-source GitHub repositories (pp. 1-3). Using propensity score matching, a staggered difference-in-differences imputation estimator, and dynamic panel generalized method of moments (GMM) models, the authors separate short-term code output spikes from persistent technical debt accumulation and test how accumulated complexity and static analysis warnings feed back into future velocity (pp. 2-3, 6-8).

## Relevance

| Dim1 (pending) | Dim2 (pending) | Dim3 (pending) | Dim4 (pending) | Total |
|:---:|:---:|:---:|:---:|:---:|
| pending | pending | pending | pending | pending |

**Verdict:** pending

Relevance scoring, chapter section assignment, and research question alignment are pending because `lit/topic.md` still contains placeholders.

## Method and validation

- **Type:** quasi-experimental longitudinal observational study (staggered difference-in-differences and dynamic panel GMM) (pp. 2-3, 5-6)
- **Validation:** pre-trend placebo Wald tests, propensity score balance diagnostics, comparison of three DiD estimators (Borusyak et al., TWFE, Callaway and Sant'Anna), Arellano-Bond GMM specification tests (Sargan and AR(2)), and subgroup sensitivity checks (usage intensity, activity level, other AI tools, adoption cohorts, languages) (pp. 5-10, 14-17)
- **Subjects or dataset:** 806 Cursor-adopting non-fork GitHub repositories with at least 10 stars (identified via `.cursorrules` or `.cursor` configuration files, adopting Jan 2024 to Mar 2025) matched 1:3 to 1,380 control repositories of the same primary language, observed monthly from Jan 2024 to Aug 2025 (801 treated and 1,172 control repositories, 21,699 total observations, 4,481 post-treatment observations in main DiD; 14,755 observations in GMM) (pp. 2, 4-5, 8, 17)
- **Metrics:** monthly commits and lines added for velocity; SonarQube static analysis warnings, duplicated lines density, and cognitive code complexity for quality; covariates including lines of code, age, monthly contributors, stars, and opened issues (p. 5)
- **Evidence:** pre-trend tests pass at p < 0.05 across all five outcomes for Borusyak et al. (p. 8) and GMM moment conditions pass Sargan (p = 0.141 to 0.639) and AR(2) (p = 0.330 to 0.734) tests (p. 8); however, quality ATT estimates diverge under the Callaway and Sant'Anna estimator (pp. 15-16)

## Findings

| Finding | Value or detail |
|---|---|
| Overall lines added (DiD ATT) | +28.58% (±13.7%, p < 0.001; log estimate 0.2514, SE 0.1063) post-adoption (pp. 7-8) |
| Overall commits (DiD ATT) | +2.63% (±4.40%; log estimate 0.0260, SE 0.0429), statistically insignificant (pp. 7-8, 15) |
| Transient velocity window | Significant gains only in months 1 and 2: commits +55.4% (m1) and +14.5% (m2); lines added +281.3% (m1) and +48.4% (m2), dissipating thereafter (pp. 2, 8) |
| Static analysis warnings (DiD ATT) | +30.26% (±6.66%, p < 0.001; log estimate 0.2644, SE 0.0511), persisting beyond month 2 (pp. 7-8) |
| Code complexity (DiD ATT) | +41.64% (±7.62%, p < 0.001; log estimate 0.3481, SE 0.0538), persisting beyond month 2 (pp. 7-8) |
| Duplicated lines density (DiD ATT) | +7.03% (±4.79%; log estimate 0.0679, SE 0.0448), statistically insignificant across all three estimators (pp. 7-8, 16) |
| Complexity effect net of velocity (GMM) | Cursor adoption adds a +9% baseline increase in code complexity (0.086, SE 0.030, p < 0.01) even when controlling for codebase size (0.852) and lines added (-0.006, NS) (p. 8) |
| Warnings driven by codebase growth (GMM) | Controlling for lines of code (0.845, p < 0.001), neither lines added (-0.000, NS) nor Cursor adoption (-0.011, NS) directly increases warnings (pp. 8, 10) |
| Quality drag on future velocity (GMM) | A 100% increase in code complexity reduces next-month lines added by 64.5% (-0.718, p < 0.001), and a 100% increase in warnings reduces it by 50.3% (-0.588, p < 0.001), against a 1.84x baseline Cursor velocity boost (p. 8) |
| Sustained-use and active subsets | Quality effects amplify in high contributor-adoption (379 treated) and config-editing (801 treated) subsets; main patterns hold in >=10-commit/month observations, Cursor-only repos (419 treated), JS/TS, Python, Go, and pre/post-agent cohorts (pp. 9-10, 16-17) |
| Estimator sensitivity on quality | Borusyak et al. (+30.26% warnings, +41.64% complexity) and TWFE (+18.48%, +26.04%, failing complexity pre-trend) show increases, whereas Callaway and Sant'Anna gives insignificant negatives (-10.49%, -3.80%) (pp. 15-16) |
| Warning categories (exploratory) | Across 195,010 sampled warnings in 20 categories, 16 increased (led by Naming Conventions +21.32, Code Hygiene +16.15, Code Complexity +15.34, Code Style +14.76 per repo-month; Logic Error +2.09; Security +1.98) and 4 decreased (API Usage -4.35, Concurrency -1.95) (p. 18) |

## Quotes

> "First, the adoption of Cursor leads to significant, large, but transient velocity increases: Projects experience 3-5x increases in lines added in the first adoption month, but gains dissipate after two months." (p. 2)

> "The only significant development velocity gain is in the first two months post Cursor adoption." (p. 8)

> "Therefore, our main estimates represent intent-to-treat (ITT) effects: the impact of adopting Cursor as measured by committing configuration, averaging over heterogeneous usage patterns." (p. 7)

> "Our study identifies quality assurance as a major bottleneck for early Cursor adopters and calls for it to be a first-class citizen in the design of agentic AI coding tools and AI-driven workflows." (p. 1)

> "Future assistants should suggest tests alongside code, flag unnecessary complexity in real time, and proactively recommend refactoring when code quality degrades" (p. 11)

## Limitations and threats

The authors identify several internal and external validity threats (pp. 7, 11, 15-17). Detection relies on committed `.cursorrules` or `.cursor` files, capturing deliberate, visible adoption rather than silent usage or exact usage intensity and persistence, making estimates intent-to-treat effects (p. 7). Model backends and Cursor versions vary unobserved across repositories, and propensity score matching leaves minor covariate imbalances (|Norm. Diff| < 0.25, pseudo-R^2 0.1412 to 0.2722) (pp. 7, 14). Both groups may use unlogged AI tools (Copilot, web chat), though filtering 382 repositories with detectable tool traces leaves results intact (pp. 7, 9-10). Beyond what the authors emphasize, two additional tensions appear in the text: quality ATT estimates turn negative and insignificant under Callaway and Sant'Anna, which the authors attribute to small cohort sizes and pre-treatment-only covariate conditioning without definitively resolving the disagreement (pp. 15-16); additionally, the text in Sections 5.1.2 and 5.2 cites a 25.1% or 25% complexity increase (pp. 10-11), whereas Table 2 and Section 4.1.2 report +41.64% for code complexity and 0.2514 (+28.58%) for lines added (pp. 7-8).

## Takeaway

Adopt the paper's empirical evidence that agentic coding tools deliver transient two-month velocity gains while creating persistent complexity and technical debt, but interpret the aggregate quality magnitudes cautiously given open-source abandonment dynamics and estimator sensitivity across DiD specifications.

## Snowball

**Backward:** `becker2025measuring`, `watanabe2025use`, `borusyak2024revisiting`, `yeverechyahu2024impact`, `besker2018technical`, `cheng2022improves`: key references on agentic coding productivity, staggered DiD methodology, and technical debt drag (pp. 12-13)
**Forward:** not yet checked
