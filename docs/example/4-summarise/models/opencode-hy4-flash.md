# Speed at the Cost of Quality

| Field | Value |
|---|---|
| Key | `he2025speed` (filename key; topic codes and references.bib are not yet defined) |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu (p.1) |
| Venue | 23rd International Conference on Mining Software Repositories (MSR '26), April 13-14, 2026, Rio de Janeiro, Brazil; DOI 10.1145/3793302.3793349 (p.1); arXiv:2511.04427v3 [cs.SE], 26 Jan 2026 (p.1) |
| Rank | Not stated in the converted text |
| Citations | Not stated in the converted text |
| Section | Pending (section map in `lit/topic.md` is still a placeholder) |
| Tier | 1 |

## Contribution

This is the first large-scale empirical investigation of the causal effect of adopting an LLM agent assistant, Cursor, on real-world project-level development velocity and code quality (p.2, p.11). It combines a staggered-adoption difference-in-differences design with propensity-score-matched controls and dynamic panel GMM to show that the velocity boost is large but transient, while static analysis warnings and code complexity rise persistently and then depress future velocity (p.2, p.8). The paper argues that quality assurance should become a first-class citizen in agentic coding tools and AI-driven workflows (p.1).

## Relevance

`lit/topic.md` still contains placeholders: there are no defined research questions, chapter section map or relevance dimensions. Scoring is deferred until the student fills it in.

| Dim1 | Dim2 | Dim3 | Dim4 | Total |
|:---:|:---:|:---:|:---:|:---:|
| PENDING | PENDING | PENDING | PENDING | PENDING (/20) |

**Verdict:** PENDING.

The paper measures project-level velocity and quality outcomes of an LLM agent assistant (p.2), but no RQ or chapter section can be assigned until `topic.md` is filled in.

## Method and validation

- **Type:** longitudinal observational quasi-experiment: staggered-adoption difference-in-differences using the Borusyak et al. imputation estimator, plus Arellano-Bond dynamic panel GMM for velocity-quality interactions (p.2, p.6).
- **Validation:** 1:3 propensity score matching within primary language, heteroskedasticity- and cluster-robust pre-trend Wald tests, alternative DiD estimators (TWFE, Callaway and Sant'Anna), alternative dataset subsets, and a replication package (p.5, p.6, p.9, p.10, p.14, p.16, p.17).
- **Subjects or dataset:** 806 GitHub repositories with `.cursorrules` files or `.cursor` folders (p.4); the analysis sample is 801 treated and 1,172 controls in Table 7 (p.17), while the introduction reports 1,380 matched controls (p.2). Adoption proxies come from 23,308 Cursor files across 3,306 non-fork repositories filtered to at least 10 stars (p.4).
- **Metrics:** velocity is measured by commits and lines added; quality by SonarQube static analysis warnings, duplicate line density and cognitive complexity (p.5).
- **Evidence:** average treatment effects on treated are +28.58% lines added and +2.63% commits, +30.26% warnings and +41.64% complexity (Table 2, p.7); GMM supports complexity as a distinct effect and the velocity-dampening role of accumulated debt (p.8).

## Findings

| Finding | Value or detail |
|---|---|
| Velocity spike is short-lived | Only the first two months are significant: commits +55.4% in month 1 and +14.5% in month 2, lines added +281.3% in month 1 and +48.4% in month 2; the averages are +28.58% lines added and +2.63% commits (p.2, p.7, p.8). |
| Technical debt persists | Warnings +30.26% and complexity +41.64% on average; duplicate line density +7.03% but insignificant; horizon effects persist beyond the adoption period (p.7, p.8). |
| Complexity is not only a scale effect | With codebase size controlled, Cursor still raises complexity by a 9% baseline; velocity increases alone do not significantly raise warnings or complexity (p.8). |
| Debt feeds back into velocity | A 100% rise in complexity cuts next-month lines added by 64.5%, and a 100% rise in warnings cuts it by 50.3%; Cursor gives a 1.84x baseline increase in lines added, which would be cancelled by roughly 5x warnings or roughly 3x complexity (p.8). |
| Robustness is uneven | Quality effects grow in sustained-usage subsets and findings persist in very active repositories and with other AI tools present (p.9, p.10); velocity estimates are robust across estimators, but quality estimates diverge, with Callaway and Sant'Anna insignificant or negative for warnings and complexity (p.15, p.16). |
| Warning content | 16 of 20 SonarQube warning categories increased post-adoption; largest per-repository monthly increases were Naming Conventions +21.32, Code Hygiene +16.15, Code Complexity +15.34 and Code Style +14.76 (p.18). |
| Printed complexity figures conflict with the tables | Body text reports 25.1% (p.10) and 25% (p.11), while Table 2 reports 41.64% (p.7); 25% is not used here as the measured effect. |

## Quotes

> "Our study identifies quality assurance as a major bottleneck for early Cursor adopters and calls for it to be a first-class citizen in the design of agentic AI coding tools and AI-driven workflows." (p.1)

> "Panel GMM models reveal that accumulated technical debt subsequently reduces future velocity, creating a self-reinforcing cycle." (p.2)

> "The only significant development velocity gain is in the first two months post Cursor adoption." (p.8)

> "high-velocity AI-powered development generally introduces, rather than resolves, code quality issues" (p.18)

## Limitations and threats

Adoption is observed only through committed configuration files, so the treatment group is visible adopters and the estimates are intent-to-treat; they may be an upper bound if committed adopters use Cursor more systematically, or conservative if they review AI code more carefully (p.7). Usage intensity, persistence, Cursor version and LLM backend are unknown (p.7). Matching is imperfect despite AUC 0.83 to 0.91, leaving unobserved confounders such as expertise, team practices and project complexity (p.4, p.7). Both groups may use other AI tools, so the comparison is against current practice rather than no AI use; 382 treated repositories may use other tools (p.7, p.10). Results may not generalize beyond open source, JavaScript, TypeScript and Python, or beyond the mid-2024 to mid-2025 technology snapshot (p.7, p.11). Quality estimates are estimator-sensitive (p.15, p.16), the SonarQube warning analysis is a convenience sample used only descriptively (p.18), and the printed 25.1% and 25% complexity figures conflict with Table 2 (p.7, p.10, p.11). The body text calls the average commit effect insignificant (p.8, p.16) even though the converted Table 2 prints significance markers beside it, and calls the complexity increase significant (p.2) even though the converted table shows no marker beside it (p.7); treat these markers as doubtful conversion artefacts and rely on the text.

## Takeaway

Adopt the causal design and the argument that quality assurance must scale with AI-era velocity, but treat the reported complexity magnitude cautiously because the text and tables disagree.

## Snowball

**Backward:** Borusyak, Jaravel and Spiess (2024), staggered DiD imputation estimator [29] (p.6, p.12); Callaway and Sant'Anna (2021) [31] and Arellano and Bond (1991) [22] (p.6, p.12); Austin (2011), propensity score methods [26] (p.4, p.12); Becker et al. (2025), early-2025 AI and experienced OSS developer productivity [27] (p.2, p.12); Watanabe et al. (2025), agentic coding pull requests [110] (p.2, p.13); Yeverechyahu et al. (2024), Copilot and OSS innovation [111] (p.3, p.13); Cheng et al. (2022), code quality and developer productivity [38] and Besker et al. (2018), technical debt and productivity [28] (p.10, p.12). Keys cannot be assigned until topic codes and `references.bib` are defined (`topic.md` placeholders).

**Forward:** not yet checked.
