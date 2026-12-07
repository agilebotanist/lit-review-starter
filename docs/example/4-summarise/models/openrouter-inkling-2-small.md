# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu |
| Venue | MSR 2026 (23rd Int. Conf. on Mining Software Repositories), Rio de Janeiro, Apr 13-14 2026. Also arXiv:2511.04427v3. DOI 10.1145/3793302.3793349 |
| Rank | A (MSR, CORE) / preprint |
| Citations | not checked |
| Section | pending (lit/topic.md placeholders) |
| Tier | 1 |

## Contribution

First large-scale, project-level causal estimate of what adopting a modern agentic AI coding assistant (Cursor) does to real open-source projects over time, not in a lab. The authors identify Cursor adopters via committed `.cursorrules`/`.cursor` files, build a propensity-score-matched never-adopting control group, and apply a staggered-adoption difference-in-differences design (Borusyak et al. imputation estimator) plus panel GMM to separate velocity effects from quality effects and test feedback loops between them.

## Relevance

Topic map incomplete (lit/topic.md still has placeholders); relevance scoring is pending until the student fills it in.

| Dim1 | Dim2 | Dim3 | Dim4 | Total |
|:---:|:---:|:---:|:---:|:---:|
| - | - | - | - | pending |

**Verdict:** PENDING (topic.md placeholders)

Directly informs any RQ about AI-assisted development's effect on velocity and code quality at the project level; strongest available causal evidence on agentic (not completion-style) assistants.

## Method and validation

- **Type:** quasi-experimental observational study (staggered difference-in-differences) + dynamic panel GMM
- **Validation:** matched control group; pre-trend Wald tests; robustness checks (high-adoption subsets, very active repos, alternative AI-tool contamination, per-language and per-cohort splits, three DiD estimators); Sargan and AR(2) tests for GMM instruments
- **Subjects or dataset:** 806 Cursor-adopting GitHub repos (>=10 stars, .cursorrules/.cursor commits, adoptions Jan 2024 - Mar 2025; data collected Apr 2025, analyzed Aug 2025) vs 1,380 matched never-adopters (p. 2); monthly panel Jan 2024 - Aug 2025, 14,755 observations in GMM models (pp. 5, 8)
- **Metrics:** commits and lines added (velocity); SonarQube static analysis warnings, duplicate line density, cognitive complexity (quality)
- **Evidence:** strong for the main DiD estimates (pre-trends pass, robust across specifications); weaker for quality outcomes, where the Callaway-Sant'Anna estimator diverges (Appendix B, pp. 15-16)

## Findings

| Finding | Value or detail |
|---|---|
| Velocity effect (ATT) | Lines added +28.58% (±13.7%, p<0.001); commits +2.63% (±4.40%, not significant) (p. 7) |
| Transient pattern | Significant velocity gains only in first 2 months: +55.4% commits and +281.3% lines added in month 1; +14.5% commits and +48.4% lines in month 2; gains dissipate after (p. 8) |
| Quality effect (ATT) | Static analysis warnings +30.26% (±6.66%); code complexity +41.64% (±7.62%); duplicate line density +7.03% (±4.79%, not significant) (p. 7) |
| Debt drags velocity | 100% increase in complexity / warnings -> 64.5% / 50.3% decrease in lines added; Cursor gain (1.84x baseline) cancelled by ~3x complexity or ~5x warnings (p. 8) |
| Complexity independent of size | Cursor raises complexity ~9% baseline even controlling for codebase size; velocity per se has no significant effect on warnings/complexity (p. 8) |
| Warning taxonomy | 16 of 20 SonarQube categories increased post-adoption; largest: naming +21.32, code hygiene +16.15, complexity +15.34, style +14.76 per repo-month; logic errors +2.09, security +1.98; API usage -4.35 (p. 18) |
| Robustness | Effects persist (and strengthen) in high-adoption and very-active subsets; qualitatively consistent across JS/TS, Python, Go and across adoption cohorts; contamination by other AI tools weakens but does not nullify (pp. 9-10, 17) |
| Estimator sensitivity | Borusyak and TWFE agree on warnings (+30.26% / +18.48%) and complexity (+41.64% / +26.04%); Callaway-Sant'Anna gives insignificant negative estimates; authors urge caution on quality outcomes (pp. 15-16) |

## Quotes

> "The adoption of Cursor leads to significant, large, but transient velocity increases" (p. 2)

> "Static analysis warnings increase by 30% and code complexity increases by 41% post-adoption" (p. 2)

> "The adoption of Cursor leads to an inherently more complex codebase" (p. 8)

> "The accumulation of static analysis warnings and code complexity decreases development velocity in the future" (p. 8)

> "quality assurance needs to scale with AI-era velocity" (p. 11)

## Limitations and threats

Admitted: ITT design — committed config files are a proxy for adoption, not usage intensity; self-selected, more process-oriented adopters (possible upper bound, or conservative if quality-conscious) (p. 7); imperfect PSM (AUC 0.83-0.91, |norm. diff| < 0.25) (pp. 5, 14); contamination from other AI tools (382 treatment repos, e.g. 345 Copilot, 63 Claude Code) (pp. 7, 10); external validity limited to OSS, mostly JS/TS/Python (p. 7); snapshot of a fast-moving tool (p. 12); quality metrics designed for human code (p. 12); complexity increase partly attributed to selection (p. 16). Internal inconsistency: p. 11 cites "25.1%" complexity increase against Table 2's 41.64%, and p. 11 cites "25% ... (Table 3)" against Table 3's ~9% baseline; treat exact complexity figure with care. The Callaway-Sant'Anna estimator contradicts the Borusyak headline on quality outcomes, and the authors concede quality findings "should be interpreted with appropriate caution" (p. 16). Not addressed: enterprise settings, where mandatory QA may break the debt-velocity cycle (p. 11).

## Takeaway

Adopt the paper's causal design and its central warning for the thesis: agentic-AI velocity gains are real but transient while quality debt persists and compounds, so any AI-assisted workflow the thesis proposes must pair generation with scaled quality assurance; treat its quality-effect sizes as contested (estimator-dependent), not settled.

## Snowball

**Backward:** `becker2025measuring` (METR RCT, ref [27]), `yeverechyahu2024impact` (Copilot DiD, [111]), `borusyak2024revisiting` (estimator, [29]), `peng2023impact` (Copilot productivity, [94]) — all worth chasing.
**Forward:** not yet checked
