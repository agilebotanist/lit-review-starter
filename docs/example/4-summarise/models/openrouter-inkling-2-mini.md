# Speed at the Cost of Quality

| Field | Value |
|---|---|
| Key | he2025speed |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu (Carnegie Mellon University) |
| Venue | MSR '26 (23rd International Conference on Mining Software Repositories), April 13-14, 2026, Rio de Janeiro, Brazil |
| Rank | conference (MSR) |
| Citations | not checked |
| Section | pending (topic.md not filled in) |
| Tier | 1 |

## Contribution

First large-scale causal estimate of how an LLM agent assistant (Cursor) affects project-level development velocity and code quality in open-source GitHub repositories. Adoption is identified through commits to `.cursorrules`/`.cursor` configuration files, and effects are estimated with a staggered-adoption difference-in-differences design (Borusyak et al. imputation estimator) plus dynamic panel GMM for velocity-quality interactions. Velocity gains are large but transient (dissipate after ~2 months), while static analysis warnings and code complexity rise persistently, and the accumulated debt dampens future velocity.

## Relevance

**Relevance dimensions pending**: `lit/topic.md` still has placeholders, so the per-dimension scoring and verdict cannot be filled in honestly. Do not treat this as a scored summary; fill in the dimensions and rerun the scoring once the student completes `topic.md`.

**Verdict:** pending (placeholder topic.md).

One sentence of substance available now: this is the only study the authors cite that directly estimates project-level velocity and quality effects of a modern agentic coding assistant with causal inference, so it is a Tier 1 must-read for any chapter section on AI-assisted development impact (p.2).

## Method and validation

- **Type:** experiment (quasi-experimental / econometric)
- **Validation:** DiD with matched control group + GMM robustness + ATT/ATT_h horizon estimates; robustness across subsets and three DiD estimators
- **Subjects or dataset:** 806 Cursor-adopting repositories (>=10 stars, adopted Jan 2024-Mar 2025; TypeScript 366, Python 118, JavaScript 60, Go 36, Rust 24) with matched never-adopter controls (1:3 propensity score matching, same primary language; 1,380 control repos on p.2; Table 7 on p.17 reports 801 treatment / 1,172 controls, 21,699 observations, 4,481 post-treatment). Observation window Jan 2024-Aug 2025 (p.4-5).
- **Metrics:** commits, lines added (velocity); SonarQube static analysis warnings, duplicate line density, cognitive complexity (quality) (p.5)
- **Evidence:** ITT-style observational causal estimate; matching AUCs 0.83-0.91 (p.4-5, Table 4 on p.14); all five outcomes pass pre-trend Wald tests at 0.05 (p.8); alternative estimator checks in Appendix B (p.16); sensitivity subsets in Section 4.3 (p.9)

## Findings

| Finding | Value or detail |
|---|---|
| ATT: commits | +2.63% (±4.40%), n.s. (p.7, Table 2) |
| ATT: lines added | +28.58% (±13.7%) (p.7, Table 2) |
| ATT: static analysis warnings | +30.26% (±6.66%) (p.7, Table 2) |
| ATT: duplicate line density | +7.03% (±4.79%), n.s. (p.7, Table 2) |
| ATT: code complexity | +41.64% (±7.62%) (p.7, Table 2) |
| First-month horizon: commits | +55.4% (p.8) |
| Second-month horizon: commits | +14.5% (p.8) |
| First-month horizon: lines added | +281.3% (p.8) |
| Second-month horizon: lines added | +48.4% (p.8) |
| Quality persistence | warnings +30.3%, complexity +41.6%, effects persist beyond first two months (p.8) |
| GMM: Cursor -> code complexity | 0.086 (0.030), a 9% baseline increase (p.8, Table 3) |
| GMM: 100% rise in complexity / warnings | -> 64.5% / 50.3% decrease in lines added (p.8) |
| GMM: Cursor -> lines added | 1.84x baseline increase (p.8) |
| Velocity gain cancellation | ~5x increase in warnings or ~3x in complexity fully cancels the Cursor velocity gain (p.8) |
| Robustness: sustained-usage subsets | quality effects amplified (p.9) |
| Robustness: other AI tools | 382 treatment repos overlap Copilot/Claude Code/Windsurf/Cline/OpenHands; findings persist, amplified in Only Cursor subset (p.9-10) |
| SonarQube category analysis | 16 of 20 categories increase; Naming Conventions +21.32 (p.18, Table 8) |

## Quotes

> "How does the adoption of LLM agent assistants impact project-level development velocity and code quality?" (p.2)

> "Our findings reveal a concerning picture... the adoption of Cursor leads to a statistically significant, large, but transient increase in project-level development velocity, along with a substantial and persistent increase in static analysis warnings and code complexity." (p.1)

> "Quality assurance as a first-class citizen in the design of agentic AI coding tools and AI-driven workflows" (p.1)

> "The Age of AI coding has arrived—our challenge now is to harness it wisely." (p.11, closing line of the conclusion)

## Limitations and threats

Authors' admission: identification is observational (ITT intent-to-treat, not usage-intensity-adjusted); only repositories committing configuration files are counted; imperfect matching (AUC 0.83-0.91, |norm. diff| < 0.25 acceptable, p.14); contamination from unobservable use of alternative AI tools; model/version heterogeneity unknown; external validity limited to open-source projects, JS/TS/Python/Go, mid-2024 to mid-2025 (p.7). Not admitted / unaddressed: the main analysis counts 806 repos (p.2) while Table 7 reports 801 treatment repos (p.17); the narrative text cites "25.1%"/"25%" increases in code complexity (p.10-11) that do not match Table 2's 41.64%/Table 3's 9%; the Callaway & Sant'Anna estimator yields negative, insignificant quality estimates (-10.49% warnings, -3.80% complexity, p.16) which the authors call noisier but do not fully reconcile; the SonarQube warning-category analysis (p.18) is explicitly a convenience sample, not causal.

## Takeaway

Adopt as the chapter's core causal evidence on agentic-coding-tool effects: treat the transient velocity gain / persistent quality-debt trade-off as the central argument, and cite the caveat that these are intent-to-treat effects on open-source JS/TS-heavy projects under fast-evolving tooling.

## Snowball

**Backward:** Borusyak et al. 2024 (DiD), Arellano & Bond 1991 (GMM), Austin 2011 (propensity matching), Chen et al. 2024 (LLM developer productivity), Becker et al. 2025, Watanabe et al. 2025, Besker et al. 2018 (technical debt), Cheng et al. 2022 (quality and productivity).
**Forward:** not yet checked (Semantic Scholar / Google Scholar).
