# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Bogdan Vasilescu, Christian Kästner |
| Venue | 23rd International Conference on Mining Software Repositories (MSR '26), Rio de Janeiro, 2026; preprint arXiv:2511.04427v3 (p. 1) |
| Rank | Peer-reviewed conference paper; journal or conference tier not classified because topic codes and dimensions are placeholders in `lit/topic.md` |
| Citations | Not reported in the converted text |
| Section | Unassigned; the chapter section map in `lit/topic.md` is a placeholder |
| Tier | 1 |

## Contribution

The paper estimates the causal effect of adopting the agentic IDE Cursor on project-level development velocity and code quality in open-source GitHub repositories (p. 1). It combines staggered-adoption difference-in-differences with propensity score matching and a matched never-treated control group, then uses dynamic panel GMM to test whether quality changes affect later velocity (pp. 2-3). Its distinct contribution is longitudinal, project-level evidence on an agentic coding assistant, since earlier work studied completion or chat tools in experiments or measured PR acceptance rather than post-adoption quality over months (pp. 2-3).

## Relevance

| Status | Reason |
|---|---|
| Pending | `lit/topic.md` still contains placeholders for the research questions, chapter sections, topic codes and scoring dimensions, so no score can be assigned. |

**Verdict:** PENDING

Once the student defines the dimensions, this paper is likely to serve questions about AI-assisted development productivity and code quality, because it directly measures both over time (p. 2).

## Method and validation

- **Type:** Observational quasi-experiment with causal inference, plus descriptive analysis of static analysis warnings
- **Validation:** Staggered-adoption DiD using the Borusyak et al. imputation estimator, pre-trend tests, alternative DiD estimators, subsample checks, panel GMM; replication package at DOI 10.5281/zenodo.18368661 (pp. 6, 11, 15-17)
- **Subjects or dataset:** 806 repositories with `.cursorrules` files or `.cursor` folders and at least 10 stars, identified from 23,308 Cursor files in 3,306 non-fork repositories; 1,380 matched never-adopting controls; monthly observations from January 2024 to August 2025 (pp. 2, 4-5)
- **Metrics:** Commits and lines added (velocity); SonarQube static analysis warnings, cognitive complexity and duplicate line density (quality); GMM models use 14,755 observations (pp. 5, 8)
- **Evidence:** Adoption is proxied by the first commit touching Cursor configuration files, so estimates are intent-to-treat effects with unknown usage intensity; matching uses six monthly lags and cumulative history, with 1:3 nearest-neighbour matching in the same language and AUC 0.83 to 0.91 (pp. 4-5, 7)

## Findings

| Finding | Value or detail |
|---|---|
| Velocity rises briefly | Borusyak ATT for lines added +28.58% and commits +2.63%, not significant for commits (p. 7); the only significant velocity gain is in the first two months: commits +55.4% then +14.5%, lines added +281.3% then +48.4% (p. 8) |
| Quality problems persist | Static analysis warnings +30.26%, code complexity +41.64%, duplicate line density +7.03% and insignificant (pp. 7-8); horizon effects for warnings and complexity remain above baseline through month 6 (p. 8) |
| Debt feeds back into velocity | Complexity and warnings reduce next-month lines added, with coefficients -0.718 and -0.588; a 100% rise in complexity or warnings implies a 64.5% or 50.3% fall in lines added, while Cursor gives a 1.84x baseline increase (p. 8) |
| Complexity is not just size | With codebase size controlled, Cursor still adds about 9% baseline complexity, and velocity increases do not significantly change warnings or complexity (p. 8) |
| High-usage and active subsets | Quality effects are amplified where contributors actively modify Cursor configuration; velocity gains persist in such subsets but remain transient overall; findings survive filters for active repositories and weaken only slightly where other AI tools may be present (pp. 9-10, 17) |
| Estimator sensitivity | Lines added is positive under all three estimators (+28.58%, +82.74%, +53.60%); Callaway and Sant'Anna gives negative, non-significant effects on warnings (-10.49%) and complexity (-3.80%), so quality magnitudes depend on estimator choice (pp. 15-16) |
| Warning categories | In a convenience sample of 195,010 warnings from 933 SonarQube rules, 16 of 20 categories rose after adoption: naming +21.32, hygiene +16.15, complexity +15.34, style +14.76, logic errors +2.09, security +1.98; API usage fell by 4.35 (p. 18) |
| Internal inconsistency | The discussion calls the complexity increase 25.1% (p. 10) and later about 25% (p. 11), while Table 2 and the results section report +41.64% and +41.6% (pp. 7-8) |

## Quotes

> "We find that the adoption of Cursor leads to a statistically significant, large, but transient increase in project-level development velocity, along with a substantial and persistent increase in static analysis warnings and code complexity." (p. 1)

> "gain is in the first two months post Cursor adoption." (p. 8)

> "AI-adopting teams may consider refactoring sprints triggered by code quality metrics, mandating test coverage requirements that scale with lines of code added" (p. 11)

## Limitations and threats

The authors admit that only repositories committing configuration files enter the treatment group, so users without committed files are missing and selection may bias estimates upward or downward; usage intensity and persistence are unknown, making the estimates intent-to-treat; model and Cursor version are unobserved; matching, despite AUC 0.83 to 0.91, cannot remove unobserved differences in expertise, teams or culture; and controls may use invisible Copilot or ChatGPT, so the comparison is against current practice rather than no AI (pp. 4-5, 7). Results may not transfer to other agents, proprietary projects or languages beyond JavaScript, TypeScript and Python, and the 2024 to 2025 study period may not represent mature tools (p. 7).

Additional concerns appear in the paper's own appendices. The Callaway and Sant'Anna estimator does not confirm the quality effects, which the authors attribute to smaller cohorts, noisy quality metrics and different covariate adjustment, while advising caution on quality findings (pp. 15-16). The warning-category analysis is a convenience sample, not a causal test (p. 18). The paper does not discuss whether SonarQube complexity and warnings measure AI-written code in the same way as human-written code, although the conclusion notes that complexity metrics were designed for human code (p. 11).

## Takeaway

Adopt the distinction between short-term velocity and lasting technical debt as a framing device, but treat the quality effect sizes as contingent on estimator and adoption proxy; any thesis use needs the verification log and a check against the student's own relevance dimensions.

## Snowball

**Backward:** `borusyak2024revisiting`, `callaway2021did`, `arellano1991tests`, `becker2025impact`, `watanabe2025agentic`, `yeverechyahu2024impact`, `cheng2022productivity`, `besker2018debt`, `fan2023survey`, `hou2024survey`, `perry2023insecure`, `pearce2022copilot` (pp. 2-3, 12-13) - these are candidate keys only; no BibTeX entry is created until metadata is checked.

**Forward:** Not yet checked.
