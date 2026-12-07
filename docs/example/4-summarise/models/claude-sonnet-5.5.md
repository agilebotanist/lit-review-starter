# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu (Carnegie Mellon University) (p. 1) |
| Venue | MSR '26, 23rd International Conference on Mining Software Repositories, April 13-14, 2026; arXiv:2511.04427v3 (p. 1) |
| Rank | pending, not stated in the paper |
| Citations | pending, not stated in the paper |
| Section | pending, `lit/topic.md` has no section map yet |
| Tier | 1 |

## Contribution

The authors estimate the causal effect of adopting an agentic coding assistant (Cursor) on
project-level velocity and code quality in open-source repositories, using a staggered
difference-in-differences design with matched controls (p. 2). They claim no earlier study
measured project-level quality after LLM adoption with causal inference (p. 3), and they add
panel GMM models of how quality feeds back into later velocity (p. 6).

## Relevance

| Dim1 | Dim2 | Dim3 | Dim4 | Total |
|:---:|:---:|:---:|:---:|:---:|
| pending | pending | pending | pending | pending |

**Verdict:** pending

Relevance cannot be scored: `lit/topic.md` still has placeholders for research questions,
section map and scoring dimensions. Score this paper after the student fills it in.

## Method and validation

- **Type:** experiment (observational, quasi-experimental) on mined repository data
- **Validation:** comparison against matched controls, pre-trend tests, alternative estimators and subset checks (pp. 8 to 10, 15 to 17); no prototype or expert review
- **Subjects or dataset:** 806 GitHub repositories with at least 10 stars that committed Cursor configuration files (p. 4), 1,380 matched never-adopters (p. 2), monthly data from January 2024 to August 2025 (p. 5)
- **Metrics:** velocity is commits and lines added per month; quality is SonarQube static analysis warnings, duplicate line density and cognitive complexity (p. 5)
- **Evidence:** adoption date is the first commit touching the Cursor configuration files (p. 2); effects come from the Borusyak et al. imputation estimator (p. 6), and interactions from Arellano-Bond panel GMM (p. 6). The evidence is observational, and the quality results depend on the estimator (see Findings).

## Findings

| Finding | Value or detail |
|---|---|
| Average velocity effect | Lines added +28.58%; commits +2.63%, not significant (p. 7, Table 2; p. 8) |
| Velocity is transient | Only the first two months are significant: commits +55.4% then +14.5%; lines added +281.3% then +48.4% (p. 8) |
| Warnings and complexity rise and stay up | Warnings +30.26%, complexity +41.64% (p. 7, Table 2); the rise persists beyond the first months (p. 8) |
| Duplication | Duplicated lines density +7.03%, not significant (p. 7, p. 8) |
| Parallel trends | All five outcomes pass the pre-trend Wald tests at the 0.05 level (p. 8) |
| Complexity rises beyond what size explains | In GMM, Cursor adoption leaves a 9% baseline increase in complexity; for warnings it has no significant effect once codebase size dynamics are held constant (p. 8) |
| Quality feeds back on velocity | A 100% rise in complexity gives a 64.5% fall in lines added, and in warnings a 50.3% fall (p. 8). The summary's author could not reproduce these from the Table 3 coefficients; check against the PDF |
| Cancelling point | The velocity gain would be cancelled by about 5x more warnings or about 3x more complexity, which the authors call unlikely (p. 8, p. 10) |
| Estimator dependence | Warnings +30.26% (Borusyak), +18.48% (TWFE), -10.49% (Callaway and Sant'Anna, not significant); complexity +41.64%, +26.04%, -3.80% (not significant) (p. 16, Table 6) |
| Usage intensity | Quality effects are stronger in repositories with sustained use (high contributor adoption, configuration changes) (p. 9) |
| Other AI tools | 382 treated repositories may also use other AI tools (345 Copilot, 63 Claude Code); findings persist, weaker (p. 10) |
| What the new warnings are | In a convenience sample of 195,010 warnings, 16 of 20 categories rise, mostly naming, hygiene, complexity and style (p. 18) |

## Quotes

> "Our study identifies quality assurance as a major bottleneck for early Cursor adopters and calls for it to be a first-class citizen in the design of agentic AI coding tools and AI-driven workflows." (p. 1)

> "systematically investigated project-level quality outcomes in the wild after LLM adoption" (p. 3, from their statement that no prior study did so)

> "gives strong evidence that code generated with Cursor in our study sample is inherently more complex than human-written code" (p. 10)

> "the findings around code quality outcomes should be interpreted with appropriate caution" (p. 16)

## Limitations and threats

The authors admit that only repositories committing Cursor files are observed, so the effect
is intent-to-treat and usage intensity is unknown; that the model and Cursor version are not
recorded; that matching is imperfect; that controls may use Copilot or ChatGPT, so the
estimate is relative to current practice and not to no AI (p. 7); and that results may not
transfer to other tools, proprietary code or other languages (p. 7, p. 11). The authors call
the matching acceptable but imperfect, with all normalised differences under 0.25 (p. 14).

What they do not stress enough is more useful. The introduction states 30% and
41% rises (p. 2), but the Callaway and Sant'Anna estimator finds no significant quality
effect (p. 16), and TWFE shows marginal pre-trends for complexity (p. 15). The discussion
quotes a 25.1% complexity rise citing Table 2 (p. 10), and 25% citing Table 3 (p. 11),
while those tables give 41.64% and 9%; the TWFE figure of 26.04% (p. 16) is close, but the
paper does not say so. Quality is measured only with SonarQube metrics, which the authors
note were designed for human-written code (p. 11). The "excitement-frustration-abandonment"
explanation is not tested (p. 10). The appendix taxonomy was built by the first author with
an LLM on a convenience sample, yet it is used to strengthen a general recommendation
(p. 18).

## Takeaway

Adopt the design (staggered difference-in-differences with matched controls, plus the
quality-to-velocity GMM) as the main longitudinal evidence on agentic assistants, but cite
the quality effects with the estimator caveat and not the headline 30% and 41%; the thesis
fit is pending until `lit/topic.md` is filled.

## Snowball

**Backward:** Becker et al. 2025 (ref. 27, controlled study, no speedup for experienced developers), Borusyak et al. 2024 (ref. 29, the estimator), Cheng et al. 2022 (ref. 38, code quality and developer productivity at Google), Besker et al. 2018 (ref. 28, technical debt and productivity), Watanabe et al. 2025 (ref. 110, agentic pull requests), Yeverechyahu et al. 2024 (ref. 111, Copilot and open-source output), Song et al. 2024 (ref. 102, Copilot in open source)
**Forward:** not yet checked
