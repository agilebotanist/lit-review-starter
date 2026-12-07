# Echoes of AI: Investigating the Downstream Effects of AI Assistants on Software Maintainability

| Field | Value |
|---|---|
| Key | `borg2026echoes` |
| Authors | Markus Borg, Dave Hewett, Nadim Hagatulah, Noric Couderc, Emma Söderberg, Donald Graham, Uttam Kini, Dave Farley |
| Venue | Empirical Software Engineering 31(6), Springer, 2026; DOI 10.1007/s10664-026-10889-1, verified via CrossRef on 2026-12-07. Read from the preprint arXiv:2507.00788v3; page numbers below are preprint pages |
| Rank | not checked (Empirical Software Engineering is a Springer journal; look up its quartile before citing a rank) |
| Citations | 4 (CrossRef, 2026-12-07) |
| Section | 2.5 |
| Tier | 1 |

## Contribution

The authors run a preregistered two-phase experiment in which one developer extends a small Java/Spring Boot application with or without an AI assistant, and a second developer, randomly assigned and working without AI, then evolves that solution (p. 1, p. 10). The second phase is a randomised controlled trial on the maintainability of AI co-developed code, measured as the next developer's completion time, perceived productivity, CodeHealth and test coverage (p. 9). The authors present this hand-off to a second developer as what earlier productivity studies lack (p. 9).

## Relevance

| Metrics | AI adoption | AI vs human | Design | Python | Total |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 3 | 3 | 4 | 4 | 0 | 14/25 |

**Verdict:** HIGH

For RQ1 it is the counterweight to `he2025speed`: under controlled conditions, code written with AI was neither harder nor easier for the next developer to evolve, and file-level maintainability did not degrade (p. 56, p. 64). Its Phase 1 code analysis also points in the same direction as `cotroneo2025human`, with fewer complexity violations but more style violations in AI-assisted code (p. 47). For RQ2 it shows how to report a two-group comparison with Wilcoxon rank-sum and Cliff's delta next to a power analysis, and how to read a null result as "no large effect" (p. 19, p. 62).

Scoring notes. Metrics 3: the main quality measure is CodeScene's CodeHealth, a size-weighted smell score from 1 to 10 (p. 4, p. 13). Cyclomatic complexity enters only as a smell threshold (Complex Method at 4 instead of 9, p. 13) and as PMD rule violations (p. 48). No Halstead measure and no Maintainability Index are computed, although the paper cites the first author's claim that CodeHealth outperforms the Maintainability Index against expert judgement (p. 4), which the metrics section must answer. AI adoption 3: professionals use their preferred tools on a realistic task, with tools and frequency reported (p. 26 to 27), but in an experiment, not in real projects. AI vs human 4: Phase 1 compares AI-assisted with unassisted solutions on CodeHealth, smells, PMD and refactorings (p. 43 to 48), but that comparison is observational because developers chose their condition (p. 42 to 43). Design 4: Shapiro-Wilk checks, Wilcoxon rank-sum with Cliff's delta, Welch's t-test with Cohen's d, and bootstrap confidence intervals (p. 19), plus a Bayesian sensitivity analysis. There is no correction for multiple testing (p. 19). Python 0: the study uses Java only, and the authors warn that the results may not generalise to Python (p. 61).

## Method and validation

- **Type:** controlled experiment, two phases; the second phase is a randomised controlled trial
- **Validation:** acceptance tests gate every solution (p. 17); frequentist and Bayesian analyses (p. 18); qualitative coding of 177 free-text answers (p. 48)
- **Subjects or dataset:** 449 people completed the pre-screening (p. 10) and 151 completed a task (p. 19). Phase 1 produced 39 AI-assisted and 37 unassisted solutions (p. 25), and Phase 2 had 75 participants, 40 treatment and 35 control (p. 31). The base system has 2 KLoC across 47 files (p. 74). Data were collected from October 2024 to January 18, 2025 (p. 17).
- **Metrics:** completion time; CodeHealth (project-level average weighted by lines of code, p. 13); JaCoCo line coverage (p. 13 to 14); perceived productivity on ten 5-point Likert items following SPACE (p. 14); PMD violations and RefactoringMiner operations for Phase 1 (p. 24)
- **Evidence:** weak for the main question. The a priori power analysis required 128 Phase 2 participants, and with 75 the tests reach 80% power only for effects of about d = 0.66 (p. 19).

## Findings

| Finding | Value or detail |
|---|---|
| Task 2 completion time | Median 136 min treatment, 173 min control; Wilcoxon p = 0.56, Cliff's δ = -0.079 (p. 32) |
| Task 2 perceived productivity | Mean 3.95 vs 4.06; Welch p = 0.37, d = -0.21 (p. 35) |
| Task 2 CodeHealth | Mean 8.49 vs 8.44; Welch p = 0.24, d = 0.28 (p. 40) |
| Task 2 CodeHealth, Bayesian | +0.10 for code from habitual AI users, 95% CrI [+0.02, +0.19], stable across priors (p. 40 to 41) |
| Task 2 test coverage | Median 0.70 in both groups; Wilcoxon p = 0.49 (p. 41) |
| Task 2 smell changes | Treatment degraded Complex Method more often, 55% vs 31%; added Complex Conditional 18% vs 3% (p. 38 to 39); no test reported |
| Task 1 speed (observational) | AI-assisted median completion time 30.7% shorter; Wilcoxon p = 0.0029, Cliff's δ = -0.42 (p. 43) |
| Task 1 CodeHealth (observational) | No difference; Wilcoxon p = 0.52, Cliff's δ = 0.09 (p. 43) |
| Task 1 PMD complexity violations | CyclomaticComplexity mean 0.05 AI-assisted vs 0.38 unassisted; NPathComplexity 0.31 vs 0.70 (p. 48) |
| Task 1 code volume | Mean added lines 642.74 AI-assisted vs 216.41 unassisted; four AI-assisted participants added more than 2,000 lines (p. 29, p. 31) |
| Tool use | GitHub Copilot 21, ChatGPT 13, Cursor 9 among AI-assisted participants (p. 27); 73.6% of volunteers had used an AI assistant (p. 24) |

## Quotes

> "Overall, it appears that contemporary use of AI assistants may reduce complexity but add stylistic clutter." (p. 47)

> "We therefore interpret our frequentist findings as evidence against large effects, rather than as evidence for the absence of any effect." (p. 62)

> "Even if individual files become highly maintainable, the sheer code volume may undermine system-level maintainability." (p. 58)

## Limitations and threats

The authors name the short-term horizon, a focus on individuals rather than teams, the small system, no security analysis (p. 59), and self-reported times for the 73 of 151 participants who worked in more than one sitting (p. 18). They also name the vague "good enough" quality bar (p. 60), a 95% male, Western sample recruited through the last author's YouTube channel (p. 62), and limited power (p. 62).

The authors do not raise the following. Phase 1 allocation is by preference, not randomised, and the AI group has more Java beginners (p. 11, p. 16), so the Phase 1 code comparisons are confounded. CodeHealth is a size-weighted average over all files (p. 13), so adding large amounts of clean code dilutes the base system's smells. That may explain why the two most prolific AI users scored highest (p. 43). All CodeHealth values fall between 8.07 and 9.12 (p. 30, p. 38), a narrow band. Several Task 2 participants evolved the same Task 1 solution (p. 28), yet the analysis assumes independence (p. 18). The conflict of interest is declared but not discussed as a threat: the first author works for CodeScene, which owns the main metric, and three co-authors consult for a firm selling AI-accelerated delivery (p. 66). Several figures disagree: the habitual users' Phase 1 speedup is 55.9% (p. 2) but 59.6% on p. 55; Cronbach's alpha is 0.82 (p. 18) but "> 0.85" (p. 62); 75 Task 1 solutions (p. 28) against 39 + 37 (p. 25); a base system of 2,500 LoC (p. 43) against 2 KLoC (p. 74). Smell-count differences are called significant without a test (p. 38, p. 47). CodeScene gives the search method a cyclomatic complexity of 13 (p. 75), yet PMD at threshold 10 flags no violation in the base system (p. 48, p. 81): the tools count differently.

Conversion note: the row labels of Table 7 are shifted by one in the converted text (p. 31). The values were read by position and checked against the medians in the text, 56.5 and 80 added lines in Task 2 (p. 53).

## Takeaway

Adapt it for section 2.5 as the controlled counter-evidence to `he2025speed`: AI-assisted code shows fewer complexity violations and no loss of file-level maintainability, but more volume and more style issues. Do not cite its Bayesian CodeHealth gain without the conflict of interest and the Java-only scope. Reuse its power reasoning when RQ2 finds no significant difference.

## Snowball

**Backward:** proposed keys, to verify before adding to `references.bib`: `borg2024ghost` (maintainability metrics including the Maintainability Index benchmarked against human assessments, ICSME 2024, p. 67: metrics section), `sjoberg2013smells` (code smells and maintenance effort, TSE, DOI 10.1109/TSE.2012.89, p. 71), `almadi2023readable` (readability of Copilot code, ASE, DOI 10.1145/3551349.3560438, p. 66), `liang2024survey` (AI assistant usability survey, ICSE 2024, DOI 10.1145/3597503.3608128, p. 69: adoption section), `ziegler2024measuring` (Copilot productivity, CACM, DOI 10.1145/3633453, p. 71: adoption section), `chatterjee2024anz` (Copilot at ANZ Bank, Python tasks, arXiv:2402.05636, p. 68). Already in `status.md`: `he2025speed` (cited as He et al. 2026, MSR, p. 69), `siddiq2022smells` (p. 70); the registered report arXiv:2408.10758 is screened as superseded.
**Forward:** not yet checked
