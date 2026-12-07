# Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects

| Field | Value |
|---|---|
| Key | `he2025speed` |
| Authors | Hao He, Courtney Miller, Shyam Agarwal, Christian Kästner, Bogdan Vasilescu |
| Venue | MSR '26 (23rd International Conference on Mining Software Repositories), 2026 |
| Rank | not stated in the paper |
| Citations | not stated in the paper |
| Section | pending (lit/topic.md has placeholders) |
| Tier | 1 |

## Contribution

The paper estimates the causal effect of adopting the Cursor LLM agent assistant on project-level development velocity and code quality in open-source GitHub projects. It builds a staggered difference-in-differences design with the Borusyak et al. imputation estimator and a propensity-score-matched control group, then adds dynamic panel GMM models to test how velocity and quality interact over time. It presents itself as the first large-scale empirical investigation of a modern agentic coding assistant on real-world projects, and finds that velocity gains are large but transient while static analysis warnings and code complexity rise persistently and later dampen velocity.

## Relevance

Relevance scoring is pending: `lit/topic.md` still has unfilled placeholders, so the research questions, section map and scoring dimensions are not defined. The paper is a primary empirical source on the measured effects of agentic coding tools and is expected to inform a thesis section on the impact of AI coding assistants, but the dimension scores cannot be assigned until `topic.md` is completed.

**Verdict:** PENDING

## Method and validation

Type: observational quasi-experimental study using causal inference, with a staggered difference-in-differences design plus dynamic panel GMM, not a controlled experiment.

Validation: treatment versus matched control group, pre-trend tests, alternative DiD estimators, and several subset analyses.

Subjects or dataset: 806 GitHub repositories that committed Cursor configuration files (`.cursorrules` files or `.cursor` folders) and had at least 10 stars, with adoption dates between January 2024 and March 2025 (p. 2, p. 4). A control group of never-adopters was built by 1:3 nearest-neighbour propensity score matching, yielding 1,380 control repositories (p. 2), matched on the same primary language (p. 5). The top languages are TypeScript (366 repositories), Python (118), JavaScript (60), Go (36) and Rust (24) (p. 4). Monthly observations run from January 2024 to August 2025; the main setting has 801 treatment and 1,172 control repositories, 21,699 observations and 4,481 post-treatment observations (p. 17).

Metrics: development velocity is measured by commits and lines added (p. 5). Code quality is measured through a technical debt lens with three SonarQube metrics: static analysis warnings, duplicate line density, and cognitive code complexity (p. 5). Time-varying covariates include lines of code, age, contributors, stars and issues opened (p. 5).

Evidence: outcome effects use the Borusyak et al. imputation estimator because two-way fixed effects can be biased under staggered adoption (p. 6, p. 16). All outcomes pass pre-trend tests at the 0.05 level (p. 8). The panel GMM models pass the Sargan instrument validity test and the AR(2) serial correlation test (p. 8). Subset checks cover usage intensity, activity level, other AI tools, programming language and adoption cohort (p. 9, p. 10, p. 16, p. 17).

## Findings

| Finding | Value or detail |
|---|---|
| Average effect on lines added | +28.58% (SE 0.1063) after Cursor adoption (p. 7, Table 2); about +28.6% in the body text (p. 8) |
| Average effect on commits | +2.63%, statistically insignificant (p. 7, p. 8) |
| Velocity gains are transient | significant only in the first two months: commits +55.4% in month 1 and +14.5% in month 2; lines added +281.3% in month 1 and +48.4% in month 2 (p. 8) |
| Static analysis warnings | +30.26% on average (p. 7, Table 2), described as +30.3% in the body text (p. 8); the increase persists beyond adoption (p. 8) |
| Code complexity | +41.64% on average (p. 7, Table 2), described as +41.6% in the body text (p. 8) |
| Duplicate line density | +7.03% in Table 2 (p. 7), but insignificant in the body text (p. 8) and not significant under any of the three estimators (p. 16) |
| Cursor effect on complexity under GMM | 9% baseline increase on average after controlling for codebase size dynamics (p. 8) |
| Quality to velocity | a 100% increase in code complexity and in static analysis warnings causes a 64.5% and a 50.3% decrease in lines added respectively (p. 8) |
| Cursor effect on velocity under GMM | 1.84x baseline increase in lines added post adoption (p. 8) |
| Cancellation threshold | the velocity gain is fully cancelled by about a 5x increase in warnings or a 3x increase in complexity (p. 8) |
| Warning categories | 16 of 20 SonarQube categories rise post adoption; largest increases are Naming Conventions +21.32, Code Hygiene +16.15, Code Complexity +15.34, and Code Style +14.76 (p. 18) |
| Sustained-usage subsamples | quality effects are stronger among repositories with continued Cursor configuration changes and high contributor adoption (p. 9) |

## Quotes

> "Our study identifies quality assurance as a major bottleneck for early Cursor adopters and calls for it to be a first-class citizen in the design of agentic AI coding tools and AI-driven workflows." (p. 1)

> "Cursor adoption produces substantial but transient velocity gains alongside persistent increases in technical debt; such technical debt accumulation subsequently dampens future development velocity." (p. 11)

> "code generated with Cursor in our study sample is inherently more complex than human-written code" (p. 10)

> "the use of AI does not change the fact that all code is a liability and the asset lies only in the code's capabilities" (p. 10)

> "quality assurance needs to scale with AI-era velocity" (p. 10)

## Limitations and threats

The authors list several internal validity limits. Adoption is observable only through committed configuration files, so the sample is repositories with visible adoption and the estimates are intent-to-treat rather than a measure of actual usage (p. 7). Usage intensity and persistence are unknown, and Cursor version and model backend are not recorded (p. 7). Matching is imperfect even with AUC between 0.83 and 0.91, leaving unobserved confounders such as developer expertise and team culture (p. 7). Both groups may use other AI tools without leaving traces, so the estimates compare systematic Cursor adoption against the state of practice, not against no AI use (p. 7). External validity is bounded to the three dominant languages and to open-source projects, and the study period is one of rapid change in model and tool capabilities (p. 7). In the appendix, the Callaway and Sant'Anna estimator returns negative but statistically insignificant quality effects, so the authors say the quality findings should be interpreted with caution (p. 16). They also note that complexity metrics were designed for human-written code (p. 11). What they do not resolve is the disagreement between estimators on quality, and the paper does not test whether the complexity metric captures AI-specific readability problems.

## Takeaway

Adopt this paper as a central empirical source: agentic assistants raise output briefly while raising warnings and complexity durably, and the accumulated debt then slows future output. For the thesis, use it to argue that quality assurance must scale with AI-era velocity, and treat the quality outcomes as directionally reliable but not settled, because the alternative estimator does not reproduce them.

## Snowball

**Backward:** Arellano and Bond [22] (p. 6, p. 12), Becker et al. [27] (p. 2, p. 12), Besker et al. [28] (p. 12), Borusyak et al. [29] (p. 6, p. 12), Callaway and Sant'Anna [31] (p. 6, p. 12), Cheng et al. [38] (p. 12), Forsgren et al. [52] (p. 12), Peng et al. [94] (p. 12), Perry et al. [95] (p. 12), Watanabe et al. [110] (p. 2, p. 13), Yeverechyahu et al. [111] (p. 12). These are the references worth chasing.
**Forward:** not yet checked.
