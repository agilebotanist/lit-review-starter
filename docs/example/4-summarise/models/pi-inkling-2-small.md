# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu |
| Venue | 23rd International Conference on Mining Software Repositories (MSR '26), April 13-14, 2026, Rio de Janeiro, Brazil |
| Rank | A (MSR; conference paper, DOI 10.1145/3793302.3793349) |
| Citations | Not checked |
| Section | pending (topic.md has placeholders) |
| Tier | 1 |

## Contribution

The first large-scale causal estimate of what adopting Cursor, a widely used LLM agent assistant, does to project-level development velocity and code quality in open-source software. Using a difference-in-differences design with staggered adoption across 806 GitHub repositories that adopted Cursor versus 1,380 matched never-adopters, the paper shows that velocity gains are large but transient while quality degradation is persistent, and that accumulated technical debt subsequently drags velocity back down.

## Relevance

Pending: `lit/topic.md` still has placeholders (research questions, section map, dimensions), so no relevance score is assigned. Candidate fit is strong for any section on AI coding assistants, developer productivity, or technical debt; it speaks directly to the gap between practitioner productivity claims and measured project-level outcomes.

| Dim1 | Dim2 | Dim3 | Dim4 | Total |
|:---:|:---:|:---:|:---:|:---:|
| - | - | - | - | -/20 |

**Verdict:** PENDING (topic.md placeholders)

## Method and validation

- **Type:** quasi-experimental observational study (difference-in-differences, staggered adoption)
- **Validation:** propensity score matching plus causal estimators; robustness checks across estimators, subsets, and programming languages
- **Subjects or dataset:** 806 Cursor-adopting GitHub repositories (identified via `.cursorrules` / `.cursor` files, >=10 stars, adoption January 2024 to March 2025), matched 1:3 against 1,380 never-adopters from a large candidate pool; monthly observations January 2024 to August 2025 (p. 4-5)
- **Metrics:** velocity (commits, lines added); quality via SonarQube (static analysis warnings, cognitive complexity, duplicate line density); technical debt framed as maintainability (p. 5)
- **Evidence:** Borusyak et al. imputation DiD estimator (main), plus TWFE and Callaway and Sant'Anna (2021) as robustness checks (p. 6, 15-16); Arellano-Bond dynamic panel GMM for velocity-quality interactions (p. 6); pre-trend Wald tests pass for all outcomes (p. 8); Appendix C taxonomy of 195,010 warnings (p. 18)

## Findings

| Finding | Value or detail |
|---|---|
| Lines added (ATT) | +28.58% (±13.7%), p<0.001 (Table 2, p. 7) |
| Commits (ATT) | +2.63% (±4.40%), not significant in Borusyak estimator (Table 2, p. 7) |
| Static analysis warnings (ATT) | +30.26% (±6.66%), p<0.001 (Table 2, p. 7) |
| Code complexity (ATT) | +41.64% (±7.62%), p<0.001 (Table 2, p. 7) |
| Duplicate line density (ATT) | +7.03% (±4.79%), not significant (Table 2, p. 7; p. 10) |
| Velocity gain concentrated early | +55.4% commits and +281.3% lines added in month 1; +14.5% and +48.4% in month 2; gains dissipate after two months (p. 8) |
| Quality effects persist | Static analysis warnings and code complexity increase persistently beyond adoption, unlike velocity (p. 8) |
| Velocity -> warnings/complexity | No significant direct effect; codebase size absorbs most variance, but Cursor still raises complexity ~9% baseline with size controlled (Table 3, p. 8) |
| Complexity/warnings -> velocity | A 100% increase in code complexity reduces lines added by ~64.5%; 100% more warnings reduces it by ~50.3%; Cursor adoption gives 1.84x baseline lines added (Table 3, p. 8) |
| Cancellation threshold | Velocity gain fully cancelled by ~5x warnings or ~3x complexity increase (p. 8, 10) |
| Robustness | Effects amplified in high-adoption and configuration-change subsets (p. 9); persist in very active repositories (p. 9); persist though weakened by other-AI-tool contamination (382 repos using Copilot/Claude Code/etc., p. 10); qualitatively consistent across JavaScript/TypeScript, Python, Go (p. 16-17) |
| Estimator divergence | Borusyak and TWFE find significant quality declines (+30.26%/+18.48% warnings; +41.64%/+26.04% complexity); Callaway and Sant'Anna finds negative but insignificant estimates; authors attribute this to small cohorts and covariate handling, urge caution (p. 16) |
| Pre-trends | All outcomes pass heteroscedasticity/cluster-robust Wald pre-trend tests; TWFE shows marginally significant pre-trends for complexity (p. 8, 15) |
| Warning taxonomy | 16 of 20 SonarQube categories increased; largest: Naming Conventions +21.32, Code Hygiene +16.15, Code Complexity +15.34, Code Style +14.76 per repo-month; Security +1.98, Logic Errors +2.09 (Table 8, p. 18) |
| Complexity debt | Code complexity rises even controlling for velocity, evidence that Cursor-generated code is inherently more complex ("complexity debt") (p. 10-11) |

## Quotes

> "Projects experience 3-5x increases in lines added in the first adoption month, but gains dissipate after two months." (p. 2)

> "Static analysis warnings increase by 30% and code complexity increases by 41% post-adoption according to the Borusyak et al. [29] DiD estimator." (p. 2)

> "Our findings reveal a nuanced relationship between velocity and quality that challenges simplistic narratives about AI coding degrading code quality." (p. 10)

> "LLM agent assistants amplify existing velocity-quality dynamics by enabling faster code production, but may not necessarily introduce more code quality issues than non-adopting projects moving with the same velocity." (p. 10)

> "The use of AI does not change the fact that all code is a liability and the asset lies only in the code's capabilities." (p. 10)

> "This effectively creates a 'complexity debt' in projects that use AI heavily..." (p. 11)

> "...quality assurance needs to scale with this AI-era velocity." (p. 18)

Note: the paper itself is inconsistent on the average complexity figure; the abstract and Table 2 report ~41% (p. 2, p. 7), while the discussion reports "25.1%, Table 2" (p. 10) and "The 25% increase in code complexity we observe (Table 3)" (p. 11). Use 41.64% (Table 2) with the caveat noted.

## Limitations and threats

Authors admit (p. 7, 10-11, 16, 18): adoption observed only via committed config files, so the sample is "observable adoption" and estimates are intent-to-treat, likely an upper bound if adopters are more systematic (or conservative if more quality-conscious); no data on usage intensity, model version, or persistence; propensity matching is imperfect (AUC 0.83-0.91, normalized differences < 0.25 but visible mean differences); contamination from other AI tools (Copilot, Claude Code) weakens estimates, though findings persist; open-source context may not generalize to enterprise settings; quality metrics were designed for human-written code; Callaway and Sant'Anna yields divergent (insignificant) quality estimates, so quality effects should be interpreted with caution; the warnings taxonomy (Table 8) is a convenience sample, not causal. The authors do not fully resolve why velocity gains vanish after two months (technical debt mechanics alone would need ~3x complexity / ~5x warnings increases, so they invoke an excitement-frustration-abandonment cycle, p. 10), and they do not measure actual defect rates or runtime reliability. SonarQube warnings are a proxy for technical debt, not correctness.

## Takeaway

Treat Cursor-class agent adoption as a velocity-for-debt trade with a self-reinforcing decay loop, and require that any AI-coding evaluation in this thesis measures quality outcomes longitudinally (warnings, complexity), not just short-term throughput; cite it for the claim that QA must scale with AI-era velocity.

## Snowball

**Backward:** `borusyak2024` (imputation DiD estimator, ref 29), `callaway2021` (alternative DiD estimator, ref 31), `becker2025` (METR RCT on early-2025 AI tools, ref 27), `peng2023` (Copilot productivity RCT, ref 94), `cheng2022` (Google code quality and productivity, ref 38), `yeverechyahu2024` (Copilot and releases, ref 111), `besker2018` (technical debt and productivity, ref 28)
**Forward:** not yet checked (no citations available at time of writing)
