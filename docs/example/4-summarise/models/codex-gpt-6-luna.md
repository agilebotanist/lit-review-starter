# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, and Bogdan Vasilescu |
| Venue | MSR ’26, 2026 (as identified in the converted paper) |
| Rank | Not assessed |
| Citations | Not checked |
| Section | Pending: `lit/topic.md` contains placeholders |
| Tier | 1 |

## Contribution

The paper estimates longitudinal, project-level effects associated with adopting Cursor’s agentic coding workflow, using GitHub repositories with committed Cursor configuration files as adoption signals. It combines a matched, staggered difference-in-differences design with dynamic panel GMM to examine development activity and static-analysis measures over time. Its central contribution is evidence that the measured velocity increase is concentrated shortly after adoption, while static-analysis warnings and cognitive complexity rise more persistently; the authors interpret the latter as a potential source of future velocity losses (pp. 2–3, 6–8).

## Relevance

Pending. `lit/topic.md` still contains placeholders, so thesis-specific dimensions and scores cannot be assigned.

| Relevance | Score |
|---|---|
| Pending | Pending |

**Verdict:** Pending

Thesis relevance cannot be determined until the research questions and section map are defined.

## Method and validation

- **Type:** Observational, quasi-experimental empirical study (pp. 2–6).
- **Validation:** Matched control group, staggered-adoption difference-in-differences using the Borusyak et al. imputation estimator, pre-trend tests, alternative estimator checks, robustness subsets, and dynamic panel GMM (pp. 4–9).
- **Subjects or dataset:** 806 GitHub repositories identified through committed `.cursorrules` files or `.cursor` folders, with adoption dates from January 2024 to March 2025; 1,380 never-adopting repositories were matched as controls. The analysis uses monthly observations from January 2024 through August 2025 (pp. 2, 4–5).
- **Metrics:** Monthly commits and lines added for velocity; SonarQube static-analysis warnings, duplicated-line density, and cognitive complexity for maintainability/technical debt. Models also control for repository size, age, contributors, stars, issues, and other listed covariates (pp. 5–6).
- **Evidence:** The paper reports significant pre-trend tests and robustness analyses across adoption-confidence, activity, and possible other-AI-tool subsets. These checks support the authors’ interpretation, but the observational design, proxy-based treatment assignment, and unmeasured confounding limit causal certainty (pp. 6–7, 9–10).

## Findings

| Finding | Value or detail |
|---|---|
| Cursor adoption is proxied by the first committed Cursor configuration file; this identifies visible adoption, not all Cursor use. | The authors identify 806 repositories and state that some developers may use Cursor without committing configuration, while the proxy does not measure usage intensity or persistence (pp. 2, 4, 7). |
| Average velocity effects are positive for lines added, but not statistically significant for commits. | The reported average effects are +28.58% for lines added and +2.63% for commits; the paper reports the latter as not significant (p. 7, Table 2; p. 8). |
| Velocity gains are concentrated in the first two months after adoption. | Estimated first- and second-month changes are +55.4% and +14.5% for commits, and +281.3% and +48.4% for lines added, respectively (p. 8). |
| Two maintainability outcomes rise on average after adoption, while duplication does not show a significant average change. | Static-analysis warnings increase by +30.26%, cognitive complexity by +41.64%, and duplicated-line density by +7.03%; the paper reports the duplication effect as insignificant (p. 7, Table 2; p. 8). These are proxy measures, not direct observations of defects or developer effort (p. 5). |
| Dynamic panel GMM suggests code-quality measures may predict lower future lines added, and Cursor adoption remains associated with complexity after controls. | The authors report that a 100% increase in static-analysis warnings and code complexity corresponds to 50.3% and 64.5% lower lines added, respectively, and estimate a 9% baseline complexity increase after controlling for velocity dynamics (p. 8). They describe these as model-based dynamic relationships, not direct experimental effects. |
| Results persist in robustness subsets, with stronger quality effects in subsets indicating more sustained Cursor use. | The authors examine high contributor adoption, configuration changes, active repositories, and repositories with/without indicators of other AI tools; they report that the main pattern persists (pp. 9–10). |

## Quotes

> “quality assurance as a first-class citizen in the design of agentic AI coding tools and AI-driven workflows” (p. 1)

> “The only significant development velocity gain is in the first two months post Cursor adoption.” (p. 8)

## Limitations and threats

The treatment proxy misses repositories that use Cursor without committed configuration files and cannot measure individual usage intensity or continued engagement; the authors therefore characterize the estimates as intent-to-treat effects and note possible selection bias (pp. 2, 7). Propensity matching controls observed repository histories but cannot remove unobserved differences such as expertise, team practices, project complexity, or organizational culture (p. 7). Both groups may also use other AI tools, so the comparison is against prevailing practice rather than against no AI use (pp. 7, 10). Finally, results may not generalize beyond open-source projects, the dominant languages in the sample, or the rapidly changing tool period studied; static-analysis and complexity metrics may not capture all dimensions of code quality (pp. 7, 11). The discussion reports a 25.1% complexity increase in one passage, whereas Table 2 and the results text report 41.64%; this summary uses the table/result value and flags the internal discrepancy for checking (pp. 7–8, 11).

## Takeaway

Treat the paper as evidence that short-term code-volume gains from agentic coding can coincide with persistent maintainability signals in open-source repositories, while keeping its proxy measures and observational limits explicit (pp. 7–11).

## Snowball

**Backward:** `borusyak2024revisiting`, `callaway2021difference`, `arellano1991tests`, `austin2011introduction`, `besker2018technicaldebt` — methods for staggered DiD, matching, panel GMM, and technical-debt/velocity relationships are cited as foundational (pp. 6–7, 12).
**Forward:** Not yet checked.
