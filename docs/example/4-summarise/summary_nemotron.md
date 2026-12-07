# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | He, H., Miller, C., Agarwal, S., Kästner, C., Vasilescu, B. |
| Venue | MSR 2026 (23rd International Conference on Mining Software Repositories) |
| Rank | A* (CORE 2023) |
| Citations | 0 (preprint, arXiv:2511.04427v3, Jan 2026) |
| Section | 2.x (pending — topic.md placeholders not filled) |
| Tier | 1 |

## Contribution

This paper provides the first large-scale causal evidence of how LLM agent assistants (specifically Cursor) affect real-world software projects. Using a difference-in-differences design with 806 Cursor-adopting GitHub repositories and 1,380 matched controls, complemented by dynamic panel GMM models, it shows that Cursor adoption yields large but transient velocity gains (3–5× lines added in month 1, dissipating by month 2) alongside persistent increases in static analysis warnings (+30%) and code complexity (+41%). The GMM analysis reveals that accumulated technical debt subsequently reduces future velocity, creating a self-reinforcing cycle.

## Relevance

| Methodological rigor | Causal evidence on LLM agents | Velocity–quality trade-off | Open-source context | Total |
|:---:|:---:|:---:|:---:|:---:|
| 5 | 5 | 5 | 4 | /20 |

**Verdict:** HIGH (pending topic.md — no RQs defined yet)

This paper directly addresses the core empirical gap around LLM agent assistants' longitudinal project-level effects. It provides causal evidence (not just correlations) for velocity–quality dynamics, which any thesis on AI-assisted development must contend with. Relevance to specific RQs cannot be scored until topic.md is filled.

## Method and validation

- **Type:** Quasi-experiment (observational causal inference)
- **Validation:** Difference-in-differences with staggered adoption (Borusyak et al. 2024 imputation estimator); propensity score matching (AUC 0.83–0.91); pre-trend tests passed; robustness checks (high-contributor-adoption subsets, activity-level subsets, other-AI-tool contamination checks); dynamic panel GMM (Arellano-Bond) for temporal interactions; Sargan and AR(2) tests passed
- **Subjects or dataset:** 806 GitHub repositories adopting Cursor (Jan 2024–Mar 2025, ≥10 stars, non-fork), matched to 1,380 never-adopter controls; monthly panel Jan 2024–Aug 2025; primary languages: TypeScript (366), Python (118), JavaScript (60), Go (36), Rust (24)
- **Metrics:** Velocity — commits/month, lines added/month; Quality — SonarQube static analysis warnings (reliability, maintainability, security), duplicate line density, cognitive complexity
- **Evidence:** Strong. DiD estimates are statistically significant (p<0.001) for lines added, static warnings, and code complexity. Pre-trend tests pass. Robustness checks confirm findings amplify in high-usage subsets and persist under other-AI contamination. GMM models validate the velocity–quality feedback loop with valid instruments (Sargan p>0.05, AR(2) p>0.05).

## Findings

| Finding | Value or detail |
|---|---|
| Lines added increase in month 1 post-adoption | +281.3% (p<0.05) (p. 7) |
| Lines added increase in month 2 post-adoption | +48.4% (p<0.05) (p. 7) |
| Commits increase in month 1 post-adoption | +55.4% (p<0.05) (p. 7) |
| Commits increase in month 2 post-adoption | +14.5% (p<0.05) (p. 7) |
| Velocity gains dissipate after month 2 | No significant ATT_h for h≥3 for commits or lines added (p. 7, Fig. 3) |
| Average ATT for lines added (overall) | +28.58% (p<0.001) (p. 7, Table 2) |
| Average ATT for commits (overall) | +2.63% (not significant) (p. 7, Table 2) |
| Static analysis warnings increase (average ATT) | +30.26% (p<0.001) (p. 7, Table 2) |
| Code complexity increase (average ATT) | +41.64% (p<0.001) (p. 7, Table 2) |
| Duplicate line density change (average ATT) | +7.03% (not significant) (p. 7, Table 2) |
| Quality degradation persists beyond adoption | Significant ATT_h for static warnings and complexity at h=0…6 (p. 8, Fig. 3) |
| GMM: Lines added → static warnings | Not significant (β ≈ 0, p>0.05) (p. 8, Table 3) |
| GMM: Lines added → code complexity | Not significant (β ≈ −0.006, p>0.05) (p. 8, Table 3) |
| GMM: Cursor adoption → static warnings | Not significant (β = −0.011, p>0.05) (p. 8, Table 3) |
| GMM: Cursor adoption → code complexity | Significant +9% baseline increase (p<0.001) (p. 8, Table 3) |
| GMM: Code complexity → future lines added | 100% complexity increase → 64.5% velocity decrease (p<0.001) (p. 8) |
| GMM: Static warnings → future lines added | 100% warnings increase → 50.3% velocity decrease (p<0.001) (p. 8) |
| GMM: Cursor adoption → future lines added | 1.84× baseline increase (p<0.001) (p. 8) |
| Velocity gain cancelled by ~5× warnings or ~3× complexity | Derived from GMM coefficients (p. 8) |
| Codebase size drives most quality variance | Lines of code coefficient ~0.85 for warnings and complexity (p. 8, Table 3) |
| Robustness: High-contributor-adoption subset | Quality effects stronger; velocity gains persist only while Cursor configs actively modified (p. 9, Fig. 4 row 1) |
| Robustness: Very active repos (≥10 commits/mo) | Findings persist but attenuated (p. 9, Fig. 4 row 2) |
| Robustness: Other AI tools (Copilot, Claude Code, etc.) | Effects weakened slightly but persist; amplified in "Only Cursor" subset (p. 10, Fig. 4 row 3) |
| Excitement–frustration–abandonment cycle hypothesized | Supported by transient velocity + sustained usage drop evidence (p. 10) |
| Cursor-generated code inherently more complex | Complexity increases even controlling for velocity dynamics (p. 10) |

## Quotes

> "Projects experience 3-5x increases in lines added in the first adoption month, but gains dissipate after two months." (p. 2)

> "Static analysis warnings increase by 30% and code complexity increases by 41% post-adoption according to the Borusyak et al. [29] DiD estimator." (p. 2)

> "Panel GMM models reveal that accumulated technical debt subsequently reduces future velocity, creating a self-reinforcing cycle." (p. 2)

> "The adoption of Cursor leads to an inherently more complex codebase; and the accumulation of static analysis warnings and code complexity decreases development velocity in the future." (p. 8)

> "A 100% increase in code complexity and static analysis warnings causes a 64.5% and 50.3% decrease in development velocity as measured by lines added, respectively." (p. 8)

> "The velocity gain from Cursor adoption would be fully cancelled out by a ∼5x increase in static analysis warnings or a ∼3x increase in code complexity." (p. 8)

> "While the absolute levels of static analysis warnings increase post adoption, a large part of this observed effect can be attributed to the causal path of increased velocity → increased code base size → increased technical debt." (p. 10)

> "That code complexity increases even after accounting for velocity dynamics gives strong evidence that code generated with Cursor in our study sample is inherently more complex than human-written code." (p. 10)

> "Open-source projects typically feature: (1) voluntary participation with low switching costs, enabling easy abandonment when tools prove frustrating; (2) distributed collaboration with varying levels of coordination, potentially reducing systematic code review that might catch AI-introduced defects..." (p. 10)

> "To overcome the technical debt accumulation ratchet, software projects using LLM agent assistants should focus on process adaptation that scales quality assurance with AI-era velocity." (p. 11)

> "The LLM agents (at the time of study) are generation-first, leaving quality maintenance as an afterthought. Future assistants should suggest tests alongside code, flag unnecessary complexity in real time, and proactively recommend refactoring when code quality degrades." (p. 11)

> "The 25% increase in code complexity we observe represents a distinct quality dimension beyond code quality issues—a 'comprehension tax' that persists regardless of functional correctness." (p. 11)

## Limitations and threats

**Authors admit:**
- Intent-to-treat only: configuration file commit ≠ sustained/intensive usage by all contributors (p. 8)
- No visibility into which Cursor version or LLM backend was used (p. 8)
- Propensity score matching cannot rule out unobserved confounders (developer expertise, team practices, culture) (p. 8)
- Control repositories may use other AI tools (Copilot, ChatGPT, etc.) without visible traces; estimates are Cursor vs. state-of-practice, not vs. no-AI (p. 9)
- External validity limited to open-source, dominant languages (JS/TS/Python), and the mid-2024–mid-2025 tool snapshot (p. 9)
- SonarQube metrics may not fully capture AI-era code quality; complexity metrics designed for human-written code (p. 11)

**Authors do not address (thesis openings):**
- No analysis of *what kinds of changes* Cursor makes (refactoring vs. new features vs. bug fixes) — only aggregate volume
- No qualitative validation: why do developers abandon? Survey or interview data would strengthen the excitement–frustration–abandonment hypothesis
- No breakdown by repository maturity/size: effects may differ for small vs. large projects
- No examination of test coverage or test quality as a mediating factor
- The "inherently more complex" claim rests on cognitive complexity metric; no human evaluation of readability/maintainability
- Generalizability to enterprise settings (mandatory review, dedicated QA) is speculative
- No cost-benefit analysis: is the transient velocity burst worth the persistent complexity debt?

## Takeaway

Adopt the causal framework (DiD + GMM) and the core finding — transient velocity gains, persistent complexity debt, feedback loop — as a baseline for any thesis on LLM agent assistants; adapt the quality-assurance-scaling recommendation into a design implication; avoid treating the open-source abandonment dynamic as universal without enterprise replication.

## Snowball

**Backward:** `borusyak2024eventstudy`, `arellano1991gmm`, `austin2011propensity`, `besker2018techdebt`, `cheng2022qualityproductivity`, `fan2023llmse-survey` — the DiD estimator, GMM foundations, matching methodology, technical debt–velocity link, quality–productivity link at Google, and the LLM-for-SE survey
**Forward:** Not yet checked (arXiv v3 Jan 2026; MSR 2026 proceedings not yet indexed)
