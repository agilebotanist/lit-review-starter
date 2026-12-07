# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu |
| Venue | MSR '26, 23rd International Conference on Mining Software Repositories, 2026 (arXiv:2511.04427v3); taken from the converted text, p. 1, not yet verified via CrossRef |
| Rank | not checked |
| Citations | not checked |
| Section | 2.5 (`aiqa`), with 2.4 (`vibe`) context |
| Tier | 1 |

## Contribution

The authors estimate the causal effect of adopting an agentic coding assistant (Cursor) on project-level velocity and code quality, using GitHub repositories whose first commit of `.cursorrules` or `.cursor` files marks the adoption date (p. 2, p. 4). They pair a staggered difference-in-differences design with the Borusyak et al. imputation estimator and a matched never-adopter control group (p. 2), then use dynamic panel GMM to test how velocity and quality feed back into each other over time (p. 6). They claim it is the first analysis of how adopting Cursor affects code quality (p. 3).

## Relevance

| Metrics | AI adoption | AI vs human | Design | Python | Total |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 3 | 5 | 4 | 5 | 2 | 19 |

**Verdict:** CRITICAL (19 of 25)

- Metrics: 3. Measures structural complexity (cognitive complexity, SonarQube warnings, duplicate-line density, lines of code) and size, but not the thesis metric suite (cyclomatic complexity, Halstead effort, Maintainability Index) and not per-repo Python metrics.
- AI adoption: 5. Adoption of an agentic coding tool (Cursor) is the core object of study, proxied by configuration-file commits in real repositories (p. 2, p. 4).
- AI vs human: 4. Compares Cursor-adopting projects with matched never-adopters on code quality (warnings, complexity, duplication), but at the project level and with estimator-dependent quality effects, not at the level of individual AI-written code.
- Design: 5. Staggered difference-in-differences (Borusyak et al. imputation estimator) with propensity matching, pre-trend tests and panel GMM (p. 2, p. 6), a design a cohort comparison can reuse directly.
- Python: 2. Python is the second most common language (118 of 806 repositories, p. 4), but the study is not Python-specific and reports no per-language results.

Serves RQ1 and RQ2, primarily via section 2.5 (AI vs human code, `aiqa`), with 2.4 (AI-assisted development, `vibe`) as context: it is the strongest empirical evidence on how AI adoption shifts project-level metrics and on the statistical design for testing those shifts across groups.

## Method and validation

- **Type:** observational causal study (quasi-experiment) on mined repository data
- **Validation:** comparison against a matched control group; pre-trend (placebo) tests; three DiD estimators; subset analyses
- **Subjects or dataset:** 806 Cursor-adopting GitHub repositories with at least 10 stars, adoptions January 2024 to March 2025, found among 23,308 Cursor files in 3,306 non-fork repositories (p. 4); 1,380 propensity-matched control repositories, 1:3 nearest neighbour matching within the same primary language (p. 2, p. 5); monthly panel from January 2024 to August 2025 (p. 5). Top languages are TypeScript (366), Python (118), JavaScript (60), Go (36), Rust (24) (p. 4).
- **Metrics:** velocity as commits and lines added per month; quality as SonarQube static analysis warnings, duplicated line density and cognitive complexity (p. 5)
- **Evidence:** all outcomes pass the cluster-robust Wald pre-trend tests at 0.05 for the main estimator (p. 8); matching models reach AUC 0.83 to 0.91 (p. 4 to 5) but explain only 14% to 27% of variance in adoption (McFadden pseudo R², p. 14); covariate balance is acceptable but imperfect, all normalized differences below 0.25 (p. 14). The quality effects do not hold under the Callaway and Sant'Anna estimator (p. 15 to 16), so the velocity evidence is stronger than the quality evidence.

## Findings

| Finding | Value or detail |
|---|---|
| Average effect on lines added (Borusyak) | +28.58% (±13.7%) (p. 7, Table 2) |
| Average effect on commits | +2.63%, not statistically significant (p. 7 to 8) |
| Velocity over time | Only months 1 and 2 after adoption are significant: commits +55.4% and +14.5%, lines added +281.3% and +48.4% (p. 8) |
| Average effect on static analysis warnings | +30.26% (±6.66%), persists beyond the first months (p. 7 to 8) |
| Average effect on code complexity | +41.64% (±7.62%), persists (p. 7 to 8) |
| Duplicated line density | +7.03%, not significant (p. 7 to 8) |
| GMM: velocity to quality | Lines added has no significant effect on warnings or complexity once codebase size is controlled; codebase size absorbs most of the variance (p. 8) |
| GMM: Cursor to complexity | Cursor still raises complexity by about 9% over projects with similar dynamics (p. 8) |
| GMM: quality to future velocity | A 100% rise in complexity or warnings lowers next-month lines added by 64.5% or 50.3%; Cursor gives a 1.84x baseline rise in lines added, cancelled by about 3x complexity or 5x warnings (p. 8) |
| Sensitivity: usage intensity | Quality effects are stronger in repositories with high contributor adoption or continued `.cursorrules` edits (p. 9) |
| Sensitivity: activity level | Findings hold in very active repositories (10 or more commits per month), with smaller magnitudes (p. 9) |
| Sensitivity: other AI tools | 382 treated repositories may also use other tools (345 Copilot); contamination weakens but does not remove the effects (p. 10) |
| Alternative estimators | Lines added: +82.74% TWFE, +53.60% Callaway and Sant'Anna. Warnings and complexity: +18.48% and +26.04% TWFE, but −10.49% and −3.80% (not significant) Callaway and Sant'Anna (p. 15 to 16, Table 6) |
| Agent release cohorts | No qualitative difference between cohorts before and after the agent feature; quality effects slightly weaker in later cohorts (p. 17) |
| Warning categories (descriptive) | 195,010 warnings from 933 rules, grouped into 20 categories; 16 rose after adoption, led by naming conventions (+21.32 per repo-month), code hygiene (+16.15), complexity (+15.34) and style (+14.76); logic errors +2.09, security +1.98 (p. 18) |

## Quotes

> "We find that the adoption of Cursor leads to a statistically significant, large, but transient increase in project-level development velocity, along with a substantial and persistent increase in static analysis warnings and code complexity." (p. 1)

> "The only significant development velocity gain is in the first two months post Cursor adoption." (p. 8)

> "LLM agent assistants amplify existing velocity-quality dynamics by enabling faster code production" (p. 10)

> "our main estimates represent intent-to-treat (ITT) effects" (p. 7)

> "The LLM agents (at the time of study) are generation-first, leaving quality maintenance as an afterthought." (p. 11)

## Limitations and threats

The authors state several. Adoption is only observed where configuration files were committed, which may bias the estimate in either direction (p. 7). Usage intensity and persistence are unknown, so the estimates are intent-to-treat (p. 7). The Cursor version and LLM backend per repository are unknown (p. 7). Matching cannot rule out unobserved confounders such as developer expertise or team practice (p. 7). Both groups may use other AI tools, so the comparison is against current practice rather than against no AI (p. 7). Results may not transfer to other tools, proprietary projects, or languages beyond JavaScript, TypeScript and Python (p. 7), and open-source settings may amplify abandonment compared with enterprise settings (p. 10 to 11). Complexity metrics were designed for human-written code (p. 11). They also concede that the code quality findings "should be interpreted with appropriate caution" given estimator disagreement (p. 16).

What they say less loudly. The quality result depends on the estimator: Callaway and Sant'Anna gives negative, non-significant estimates for warnings and complexity (p. 16), yet the abstract reports the quality increase without that caveat (p. 1). The paper is internally inconsistent on the complexity effect: +41.64% in Table 2 (p. 7), "25.1%, Table 2" in the discussion (p. 10), and "25% ... (Table 3)" in the practical implications (p. 11), while the GMM estimate is about 9% (p. 8). Sample sizes also differ: 806 treated and 1,380 controls in the text (p. 2, p. 4), 801 and 1,172 in Table 7 (p. 17). The "excitement-frustration-abandonment cycle" offered for the transient velocity gain (p. 10) is a hypothesis; the paper has no direct measure of abandonment beyond the configuration-edit subset (p. 9). Velocity is measured by commits and lines added only, which reward volume. The warning taxonomy was built by the first author with Claude Opus 4.5 and used only descriptively (p. 18). A thesis could open here: measuring actual agent usage, or testing whether quality gates offset the complexity effect.

Conversion note: the significance stars in Table 2 (p. 7) and the cells of Table 3 (p. 8) are misaligned in the converted text. The findings above follow the prose on p. 8, which states that the commit effect is not significant.

## Takeaway

Adapt: cite it as the strongest current causal evidence that agentic assistants trade short velocity gains for lasting complexity, but report the quality effect with its estimator dependence and the internal inconsistency in the complexity figure.

## Snowball

**Backward:** proposed keys, to verify before adding to `references.bib`: `becker2025measuring` (Becker et al. 2025, experienced developers not faster with early-2025 AI, ref. 27, p. 2), `watanabe2025agentic` (Watanabe et al. 2025, 567 Claude Code PRs, 83.8% merged, ref. 110, p. 2), `borusyak2024revisiting` (imputation DiD estimator, ref. 29), `yeverechyahu2024impact` (DiD on Copilot and open-source innovation, ref. 111, p. 3), `song2024impact` (Copilot and collaborative OSS, 6.5% productivity gain, ref. 102, p. 3), `cheng2022improves` (code quality and developer productivity at Google, ref. 38), `besker2018technical` (technical debt and productivity, ref. 28), `kumar2025intuition` (enterprise AI productivity, ref. 73, p. 11), `daniotti2025using` (global diffusion of AI coding, ref. 43, p. 3)
**Forward:** not yet checked
