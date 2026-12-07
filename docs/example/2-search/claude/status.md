# Paper inventory — <Student Name>

The single source of truth for what exists and how far it has been processed. Updated in
the same turn as the work it records.

Updated: 2026-12-07

| # | Key | Title | Section | PDF | Converted | Summary | BibTeX | Relevance |
|---|-----|-------|---------|-----|-----------|---------|--------|-----------|
| 1 | `he2026cursor` | Speed at the Cost of Quality: How Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects | 2.5 | yes (arXiv preprint) | no | no | yes | HIGH (provisional, from abstract): difference-in-differences on real GitHub projects; Cursor adoption followed by a lasting rise in static analysis warnings and code complexity; closest design to the cohort comparison; RQ1, RQ2 |
| 2 | `cotroneo2025human` | Human-Written vs. AI-Generated Code: A Large-Scale Study of Defects, Vulnerabilities, and Complexity | 2.5 | yes (arXiv preprint) | no | no | yes | HIGH (provisional, from abstract): over 500k Python and Java samples; AI code reported simpler and more repetitive, human code more complex; sets an expectation for RQ1 complexity metrics |
| 3 | `santamolison2025llm` | Is LLM-Generated Code More Maintainable & Reliable Than Human-Written Code? | 2.5 | yes (arXiv preprint) | no | no | yes | HIGH (provisional, from abstract): Python solutions, SonarQube maintainability and reliability, LLM against human; RQ1 |
| 4 | `borg2026echoes` | Echoes of AI: Investigating the Downstream Effects of AI Assistants on Software Maintainability | 2.5 | yes (arXiv preprint) | no | no | yes | MED (provisional, from abstract): controlled experiment, Java; no detectable maintainability difference; counter-evidence for RQ1 |
| 5 | `dakhel2023copilot` | GitHub Copilot AI Pair Programmer: Asset or Liability? | 2.5 | yes (arXiv preprint) | no | no | yes | HIGH (provisional, from abstract): Copilot solutions compared with human-provided solutions to programming tasks; RQ1 |
| 6 | `liu2024refining` | Refining ChatGPT-Generated Code: Characterizing and Mitigating Code Quality Issues | 2.5 | yes (arXiv preprint) | no | no | yes | MED (provisional, from abstract): 4,066 ChatGPT programs in Java and Python, maintainability issues by static analysis; no human baseline; RQ1 |
| 7 | `nguyen2022copilot` | An Empirical Evaluation of GitHub Copilot's Code Suggestions | 2.5 | no (download.md) | no | no | yes | MED (provisional, from title and venue): early, well-cited MSR evaluation of Copilot suggestions; RQ1 |
| 8 | `yetistiren2022copilot` | Assessing the Quality of GitHub Copilot's Code Generation | 2.5 | no (download.md) | no | no | yes | MED (provisional, from title and venue): Copilot output quality on a code generation benchmark; RQ1 |
| 9 | `siddiq2022smells` | An Empirical Study of Code Smells in Transformer-based Code Generation Techniques | 2.5 | no (download.md) | no | no | yes | LOW (provisional, from title and venue): code smells in generated code; background for RQ1 |

Relevance above is provisional: it comes from abstracts, not from the five-dimension
scoring in `topic.md`, which happens in Phase 3.

Downloaded PDFs are arXiv preprints of the published versions cited in `references.bib`.
Page numbers in summaries will refer to the preprint; check them against the version of
record before quoting in the thesis.

## Foundational references, BibTeX only

Standards, books and classics cited without a PDF in the repo.

| # | Key | Title | Section | Notes |
|---|-----|-------|---------|-------|

## Search log

| Date | Section | Queries | Sources | Result |
|------|---------|---------|---------|--------|
| 2026-12-07 | 2.5 | Tier 1 query from `topic.md`, plus variants: human vs LLM code quality, Cursor adoption difference-in-differences, Copilot code quality, ChatGPT code quality in repositories, students and AI code quality | arXiv, CrossRef (Semantic Scholar refused with HTTP 429, so citation counts come from CrossRef) | 9 papers included; Tier 2 and 3 not needed |

## Screened, not included (section 2.5)

| Paper | Reason |
|-------|--------|
| Marchezan et al. 2026, arXiv:2610.24093, AI-assisted development and code similarity, quality, evolution | Very close to the thesis design (pre-LLM vs LLM eras, Java and Python projects), but an October 2026 preprint with no CrossRef record and no verifiable citations. Recheck in Phase 4. |
| Andleeb et al. 2025, arXiv:2510.00946, ChatGPT in CS1, code quality | Student code with and without ChatGPT, but in C, and a preprint with no CrossRef record. Recheck in Phase 4. |
| Geruslu et al. 2026, arXiv:2603.25146, SLR of factors in AI code quality | Preprint with no CrossRef record; useful for snowballing its 24 primary studies. |
| Borg et al. 2024, arXiv:2408.10758, registered report | Superseded by `borg2026echoes`. |
| Yetistiren et al. 2023, arXiv:2304.10778 | Extended preprint of `yetistiren2022copilot`; no published version found in CrossRef. |
| Ghosh Paul et al. 2025, arXiv:2510.03029, smells of LLM code | Java only; the published version (ICCBDC 2025) has 1 citation. |

<!--
Relevance is HIGH / MED / LOW followed by a reason and the RQ it serves. A bare "HIGH"
tells the next reader nothing.
Keys match references.bib exactly. A key that appears in one and not the other is a bug.
-->
