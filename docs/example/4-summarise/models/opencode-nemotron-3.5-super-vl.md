# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He et al. (Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu) |
| Venue | 23rd International Conference on Mining Software Repositories (MSR ’26), 2026 |
| Rank | not checked (ACM conference paper; topic.md defines no ranking policy) |
| Citations | n/a — published 2026 (arXiv:2511.04427v3, 26 Jan 2026; DOI 10.1145/3793302.3793349) |
| Section | pending — topic.md chapter map has placeholders |
| Tier | 1 |

## Contribution

The first large-scale causal study of a modern LLM agent assistant (Cursor) on project-level development velocity and code quality in open source. Using a difference-in-differences design with staggered adoption, propensity-score-matched controls, and the Borusyak et al. imputation estimator, plus panel GMM for velocity-quality feedback, the paper shows Cursor adoption produces large but short-lived velocity gains and persistent quality degradation that subsequently slows future development (p. 1, p. 2).

## Relevance

| Dim1 | Dim2 | Dim3 | Dim4 | Total |
|:---:|:---:|:---:|:---:|:---:|
| pending | pending | pending | pending | /20 |

**Verdict:** PENDING — `lit/topic.md` still holds placeholders, so no relevance dimensions are defined yet and the paper cannot be scored. Dimensions to score once defined: causal evidence on LLM agent assistants, velocity-quality trade-offs, and open-source context. Marking pending and writing the summary anyway per instructions.

<One or two sentences on what this gives the thesis, naming the RQ it serve — pending: research questions are undefined in topic.md.>

## Method and validation

- **Type:** quasi-experiment / econometric causal inference (staggered adoption DiD) with dynamic panel GMM
- **Validation:** pre-trend (placebo) tests, 1:3 propensity-score matching, checks across three DiD estimators (Borusyak et al., two-way fixed effects, Callaway and Sant’Anna), subset checks for usage intensity, activity level, other AI tools, programming language, and adoption cohort; replication package on Zenodo (p. 5, p. 8, p. 9, p. 11, p. 12, p. 16)
- **Subjects or dataset:** 806 Cursor-adopting GitHub repositories (most adopted between August 2024 and March 2025) matched to 1,380 never-adopting controls; monthly panel January 2024 to August 2025; 14,755 repository-months in the GMM models; 21,699 total observations in the main setting; dominant languages TypeScript, Python, JavaScript, Go (p. 2, p. 4, p. 8, p. 17)
- **Metrics:** velocity — commits and lines added; quality — static analysis warnings, duplicate line density, code complexity (SonarQube cognitive complexity), computed with a local SonarQube Community server (p. 5)
- **Evidence:** Borusyak ATT estimates with standard errors and confidence intervals, event-study plots, Sargan and AR(2) tests for GMM instruments, balance checks on matched covariates (p. 7, p. 8, p. 14, p. 16)

## Findings

| Finding | Value or detail |
|---|---|
| F1 | Cursor adoption raises lines added by +28.58% (±13.7%) on average; the average effect on commits is small and not significant (+2.63%, ±4.40%) | p. 7, Table 2 |
| F2 | Velocity gains are transient: significant only in the first two months (commits +55.4% month 1, +14.5% month 2; lines added +281.3% month 1, +48.4% month 2), then dissipate to baseline | p. 8, Figure 3 |
| F3 | Static analysis warnings rise +30.26% (±6.66%) and code complexity rises +41.64% (±7.62%); duplicate line density (+7.03%) is not significant; quality effects persist beyond the adoption period | p. 7–8, Table 2, Figure 3 |
| F4 | Panel GMM: a 100% increase in code complexity cuts future lines added by −64.5%; warnings by −50.3%; Cursor adds 1.84x baseline lines post adoption, so the gain is cancelled by roughly a 3x rise in complexity or a 5x rise in warnings; Cursor’s direct effect on complexity is a 9% baseline increase holding codebase size constant | p. 8–9, Table 3 |
| F5 | Warning-category drill-down (195,010 warnings from 933 SonarQube rules): 16 of 20 categories increase; largest are Naming Conventions (+21.32), Code Hygiene (+16.15), Code Complexity (+15.34), Code Style (+14.76); Security (+1.98) and Logic Error (+2.09) also rise | p. 18, Table 8 |
| F6 | Robust across activity levels and language groups (JavaScript/TypeScript, Python, Go); stronger where developers actively modify Cursor files; slightly weaker where other AI tools are present (382 treatment repos may use other tools: 345 Copilot, 63 Claude Code, 37 Windsurf, 13 Cline, 2 OpenHands) | p. 9–10, Figure 4; p. 17, Table 7 |
| F7 | Matching quality is high but imperfect: per-cohort AUC 0.8281–0.9144, McFadden’s R² 14.12%–27.22%; covariate balance is within the paper’s acceptable range but not the tightest band | p. 4–5, p. 14, Table 4, Table 5 |

## Quotes

> "We find that the adoption of Cursor leads to a statistically significant, large, but transient increase in project-level development velocity, along with a substantial and persistent increase in static analysis warnings and code complexity." (p. 1, abstract)
>
> "developers self-reporting multi-fold (as large as 10x) productivity increases" (p. 1, introduction)
>
> "the velocity gain from Cursor adoption would be fully cancelled out by a ~5x increase in static analysis warnings or a ~3x increase in code complexity" (p. 8–9, Section 4.2)
>
> AI-adopting teams should "focus on process adaptation that scales quality assurance with AI-era velocity" (p. 10, Section 5.2)

## Limitations and threats

The treatment proxy only observes repositories that commit Cursor configuration files, so estimates are intent-to-treat effects and usage intensity is unknown (p. 6). Unobserved confounders (developer expertise, team practices, project complexity) may remain despite matching (p. 6–7). Contamination: treatment and control repositories may use other AI tools without visible traces (p. 6–7, p. 10). External validity is limited to open-source projects, the study period (mid-2024 to mid-2025), and the dominant languages; results may not generalize to enterprise settings or to Java, C/C++, Rust (p. 7, p. 11). Complexity metrics were designed for human-written code and may not fit AI-generated patterns (p. 11). The warning-category analysis is a convenience sample, not causal (p. 18).

## Takeaway

Adopt with caution: treat AI-generated code as requiring quality assurance that scales with AI-era velocity, because complexity debt accumulates even while initial velocity gains fade. Directly relevant to any thesis RQ on AI coding assistants and the velocity–quality trade-off (RQ definitions pending in topic.md).

## Snowball

**Backward:** `becker2025measuring`, `watanabe2025use`, `peng2023impact`, `cui2024effects`, `yeverechyahu2024impact` — references worth chasing for prior agent-assistant and Copilot evidence.
**Forward:** not yet checked (paper published 2026; citation indexes not yet populated).
