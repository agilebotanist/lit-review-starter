# Verification log

Every load-bearing claim in `insights/` (each number, each quote, each "X shows Y") gets one
row before it reaches the thesis. Check deterministically first: grep the converted text,
resolve the DOI. A second model from another vendor only for what grep cannot settle.

One fact per row: a number and the definition of its metric are two rows, each with its
own page. Grep the claim's number or key word to find the passage, then read the hit:
`verbatim` (the passage says it as written) · `partial` (paraphrased or rounded: fix the
wording to match the source) · `not found` (no passage: give a second model the section the
summary cites, or reread it, then rewrite or drop). Result of a DOI lookup: `match` or `mismatch` (authors,
title, year). Nothing `not found` or `mismatch` is kept on trust.

| # | Claim | Key | Check | Result | Where | Action |
|---|-------|-----|-------|--------|-------|--------|
| V1 | Code Complexity +41.64% after Cursor adoption | `he2025speed` | `grep -n "41.64" lit/converted/aiqa_16_he2025_*.md` | verbatim | line 220, p. 7 Table 2 | none |
| V2 | Code Complexity: "Overall cognitive complexity", per SonarQube | `he2025speed` | `grep -n "cognitive" lit/converted/aiqa_16_he2025_*.md` | verbatim | line 144, p. 5 | name the metric in the insight |
| V3 | draft reference: authors Muske, Serebrenik | `guo2023falsepositives` | `get_crossref_paper_by_doi` 10.1109/TSE.2023.3329667 | mismatch | CrossRef: Guo, Tan, Liu et al. | authors corrected in the draft and `references.bib` |
| V4 | Metadata: Cotroneo, Improta, Liguori; ISSRE 2025, IEEE, pp. 252-263; 22 citations | `cotroneo2025human` | `get_crossref_paper_by_doi` 10.1109/issre66568.2025.00035 (2026-12-07) | match | CrossRef record; `references.bib` entry agrees | none |
| V5 | Summary numbers checked against the paper | `cotroneo2025human` | `check_numbers.py lit/summaries/cotroneo2025human.md lit/converted/cotroneo2025human.md` | 47 checked, 0 flagged (final version) | whole summary | none |
| V6 | Python ChatGPT defective samples 110,528, from a merged Table III cell | `cotroneo2025human` | `grep -n "110,528" lit/converted/cotroneo2025human.md` | partial: cell reads "110,5282,549185,110" | line 130, p. 7 Table III | confirmed by recomputing 110,528 / 285,249 = 38.75%, the share stated in prose (line 145, p. 7) |
| V7 | Java DeepSeek defective samples 155,077, from a merged Table III cell | `cotroneo2025human` | `grep -n "155,077" lit/converted/cotroneo2025human.md` | partial: cell reads "155,07734,382242,437" | line 134, p. 7 Table III | confirmed by recomputing 155,077 / 221,795 = 69.92%, as in prose (line 145, p. 7) |
| V8 | Gap values NLOC −6.75, CCN −1.66, tokens −63.74, unique tokens −7,756 | `cotroneo2025human` | `grep -n "6.75" lit/converted/cotroneo2025human.md` | verbatim | line 227, p. 11 | none |
| V9 | Definition of those gaps: model mean minus human value, averaged over Python and Java | `cotroneo2025human` | recomputed by hand from Table V (NLOC: Python −7.21, Java −6.29, mean −6.75; CCN −1.87, −1.45, mean −1.66) | not found as text: own recomputation, matches all four values | Table V, lines 212 to 218, p. 10 | summary labels it as own recomputation |
| V10 | The paper runs no statistical test; "significantly" is descriptive | `cotroneo2025human` | `grep -n -i` for p-value, wilcoxon, mann, kruskal, statistical, t-test, effect size, median, standard deviation | not found (no hits) | whole file | absence stated in the summary; Design scored 1 |
| V11 | No Halstead measures and no Maintainability Index | `cotroneo2025human` | `grep -n -i` for halstead, maintainability index | not found (no hits) | whole file | Metrics scored 4, not 5 |
| V12 | About 47% of human Python defects are protected-access (202,259 of 429,247) | `cotroneo2025human` | `grep -n "202,259" lit/converted/cotroneo2025human.md` | verbatim | line 145, p. 7 | none |
| V13 | Metadata: Santa Molison, Moraes, Melo, Santos, Assunção; ESEM 2025, IEEE, pp. 151-162; 14 citations | `santamolison2025llm` | `get_crossref_paper_by_doi` 10.1109/esem64174.2025.00036 (2026-12-07) | match | CrossRef record; `references.bib` entry agrees | none |
| V14 | Summary numbers checked against the paper | `santamolison2025llm` | `check_numbers.py lit/summaries/santamolison2025llm.md lit/converted/santamolison2025llm.md` | first run 2 flagged; final run 45 checked, 0 flagged | whole summary | "below 0.02" (own bound) replaced by the table value 0.019 (p. 8); "2.2" was a thesis section number, reworded |
| V15 | Bug odds ratios zero-shot vs human 0.008, 0.006, 0.0005; text states them as 0.8%, 0.6%, 0.05% | `santamolison2025llm` | `grep -n "0.0005" lit/converted/santamolison2025llm.md` | verbatim | line 252, p. 8 Table II; prose line 130, p. 6 | none: the percent form in the prose is the odds ratio times 100 |
| V16 | Human solutions with blocker bugs 87.50%, 71.27%, 86.30% by level | `santamolison2025llm` | `grep -n "87.50\|71.27\|86.30" lit/converted/santamolison2025llm.md` | partial: Table I merged with Table IV in conversion; level assigned by row order | lines 194, 209, 225, p. 8; range 71.27 to 87.50 confirmed in prose, line 130, p. 6 | denominator not stated in the paper; summary says so |
| V17 | Code smell odds ratio zero-shot vs human 3.57 at introductory level | `santamolison2025llm` | `grep -n "3.57" lit/converted/santamolison2025llm.md` | verbatim | line 173, p. 7; line 186, p. 8 Table III | none |
| V18 | Effort minutes: introductory human 7.20, zero-shot 3.75; competition human 6.95, fine-tuned 7.60 | `santamolison2025llm` | `grep -n "7.20 min" lit/converted/santamolison2025llm.md` | verbatim | line 176, p. 7 | none |
| V19 | Pass@1 few-shot 0.87 (Table V) against 0.86 (introduction) | `santamolison2025llm` | `grep -n "0.86\|0.87" lit/converted/santamolison2025llm.md` | verbatim, two values | line 34, p. 1; line 246, p. 8 | inconsistency reported in the summary; use the table value |
| V20 | Finding 7 bound "≤ 0.19%" contradicts fine-tuned vs human interview odds ratio 0.019 | `santamolison2025llm` | `grep -n "0.19%\|0.019" lit/converted/santamolison2025llm.md` | verbatim, two values | line 262, p. 9; line 254, p. 8 | inconsistency reported; do not cite the 0.19% bound |
| V21 | Text says human differs from fine-tuned at all levels; Table IV shows significance only at interview | `santamolison2025llm` | read line 176 (p. 7) against line 205 (p. 8) and Finding 7, line 262 (p. 9) | partial: prose and table disagree; Finding 7 agrees with the table | lines 176, 205, 262 | summary follows the table |
| V22 | No structural metrics: no cyclomatic or cognitive complexity, Halstead, Maintainability Index or lines of code | `santamolison2025llm` | `grep -n -i` for cyclomatic, halstead, maintainability index, lines of code, radon, cognitive | not found, except "Radon" in related work | line 34, p. 1 | Metrics scored 2 |
| V23 | No multiple-comparison correction, no Kruskal-Wallis, no medians | `santamolison2025llm` | `grep -n -i` for holm, bonferroni, correction, kruskal, median, standard deviation | not found (no hits) | whole file | absence stated in the summary; Design scored 4, not 5 |
| V24 | Jamil, Abid, Shamail, MSR 2025, pp. 478-489 (snowball candidate, ref. 14) | `jamil2025llms` (proposed) | `get_crossref_paper_by_doi` 10.1109/MSR66628.2025.00081 (2026-12-07) | match; 11 citations | CrossRef record | not yet in `references.bib`; fetch and read before adding |
| V25 | Metadata: Borg, Hewett, Hagatulah, Couderc, Söderberg, Graham, Kini, Farley; Empirical Software Engineering 31(6), Springer, 2026; 4 citations | `borg2026echoes` | `get_crossref_paper_by_doi` 10.1007/s10664-026-10889-1 (2026-12-07) | match | CrossRef record; `references.bib` entry agrees | none |
| V26 | Summary numbers checked against the paper | `borg2026echoes` | `check_numbers.py lit/summaries/borg2026echoes.md lit/converted/borg2026echoes.md` | first run 43 checked, 8 flagged; final run 40 checked, 5 flagged, all justified in V27 to V29 | whole summary | thesis section numbers "2.2" and "2.4" reworded to section names; remaining flags are conversion artefacts |
| V27 | 80% power only for effects of about d = 0.66 with 75 Phase 2 participants | `borg2026echoes` | `grep -n 'd≈\*0\*\.\*66' lit/converted/borg2026echoes.md` | verbatim; converter wrote the decimal as `0*.*66`, so the script missed it | line 239, p. 19 | none |
| V28 | Task 2 CodeHealth, Bayesian: +0.10, 95% CrI [+0.02, +0.19] for code from habitual AI users | `borg2026echoes` | `grep -n '+0\*\.\*02\*,\*+0\*\.\*19' lit/converted/borg2026echoes.md` | verbatim, decimals written as `0*.*10`; p. 40 prose gives "+0.1", p. 41 box "+0.10" | lines 563 (p. 40) and 570 (p. 41) | none |
| V29 | Cronbach's alpha 0.82 (p. 18) against "> 0.85" (p. 62) | `borg2026echoes` | `grep -n '0\.82\|α >\*0\*\.\*85' lit/converted/borg2026echoes.md` | verbatim, two values | line 223, p. 18; line 878, p. 62 | inconsistency reported in the summary; use 0.82, the value computed in the method |
| V30 | Phase 1 speedup for habitual AI users: 55.9% against 59.6% | `borg2026echoes` | `grep -n '55\.9%\|59\.6%' lit/converted/borg2026echoes.md` | verbatim, two values | lines 23 (p. 2), 35 (p. 3), 886 (p. 63): 55.9%; line 808 (p. 55): 59.6% | inconsistency reported; for the thesis cite the frequentist 30.7% median instead |
| V31 | Task 1 solutions: 75 (p. 28) against 39 + 37 = 76 (p. 25) | `borg2026echoes` | `grep -n 'Of the 75 Task 1' lit/converted/borg2026echoes.md`; read line 353 | verbatim, two values | line 390, p. 28; line 353, p. 25 | inconsistency reported; not used in an argument |
| V32 | Base system 2,500 LoC (p. 43) against 2 KLoC across 47 files (p. 74) | `borg2026echoes` | `grep -n '2,500 LoC\|2 KLoC' lit/converted/borg2026echoes.md` | verbatim, two values | line 603, p. 43; line 1111, p. 74 | summary uses the appendix value and reports the discrepancy |
| V33 | Table 7 row labels shifted in conversion; added lines Task 2 medians 56.5 and 80 | `borg2026echoes` | `grep -n '56\.5 added LoC' lit/converted/borg2026echoes.md` | verbatim in prose; matches the "deleted lines" row of Table 7 read by position | line 783, p. 53; Table 7 lines 424 to 434, p. 31 | means cited by position; Task 1 medians not cited |
| V34 | No Halstead measure and no Maintainability Index computed; MI only named as a competitor of CodeHealth | `borg2026echoes` | `grep -n -i 'halstead\|maintainability index' lit/converted/borg2026echoes.md` | Halstead not found; "Maintainability Index" once | line 55, p. 4 | Metrics scored 3, not higher |
| V35 | No correction for multiple testing | `borg2026echoes` | `grep -n 'did not apply corrections' lit/converted/borg2026echoes.md` | verbatim | line 239, p. 19 | stated in the summary; Design scored 4, not 5 |
| V36 | Quote: "may reduce complexity but add stylistic clutter" | `borg2026echoes` | `grep -n 'reduce complexity but add stylistic clutter' lit/converted/borg2026echoes.md` | verbatim | line 684, p. 47 | none |
| V37 | Quote: "evidence against large effects, rather than as evidence for the absence of any effect" | `borg2026echoes` | `grep -n 'evidence against large effects' lit/converted/borg2026echoes.md` | verbatim | line 878, p. 62 | none |
| V38 | First author employed by CodeScene, maker of the CodeHealth metric | `borg2026echoes` | `grep -n 'employed by CodeScene' lit/converted/borg2026echoes.md` | verbatim | line 924, p. 66 | stated in the summary as an undiscussed threat |

### Section 2.5 insight (`lit/insights/2.5_aiqa.md`)

Verified 2026-12-07. Every number and quote in the insight, grepped in `lit/converted/`,
plus one DOI lookup. Page numbers are preprint pages, as in the summaries.

| # | Claim | Key | Check | Result | Where | Action |
|---|-------|-----|-------|--------|-------|--------|
| V39 | Repository code complexity +41.64% after Cursor adoption, main (Borusyak) estimator | `he2025speed` | `grep -n "41.64" lit/converted/he2025speed.md` | verbatim | line 220, p. 7 Table 2 | none |
| V40 | Static-analysis warnings +30.26% after adoption | `he2025speed` | `grep -n "30.26" lit/converted/he2025speed.md` | verbatim | line 218, p. 7 Table 2 | none |
| V41 | Lines added +28.58% after adoption | `he2025speed` | `grep -n "28.58" lit/converted/he2025speed.md` | verbatim | line 217, p. 7 Table 2 | not used in the draft paragraph |
| V42 | Velocity gain significant only in the first two months | `he2025speed` | `grep -n "first two months" lit/converted/he2025speed.md` | verbatim | line 276, p. 8 | none |
| V43 | Callaway and Sant'Anna gives negative, non-significant warnings (-10.49%) and complexity (-3.80%) | `he2025speed` | `grep -n "10.49" lit/converted/he2025speed.md` | verbatim | lines 535 and 559, p. 15 to 16 | none |
| V44 | Quote: "substantial and persistent increase in static analysis warnings and code complexity" | `he2025speed` | `grep -n "substantial and persistent" lit/converted/he2025speed.md` | verbatim | line 31, p. 1 | none |
| V45 | Metadata: He, Miller, Agarwal, Kästner, Vasilescu; MSR '26, ACM, pp. 181-193; 14 citations | `he2025speed` | `get_crossref_paper_by_doi` 10.1145/3793302.3793349 (2026-12-07) | match | CrossRef record; `references.bib` entry agrees on authors, year, pages, DOI | the summary's venue line said "not yet verified"; update it |
| V46 | Python human NLOC 12.72 and CCN 3.97; ChatGPT 6.89 and 2.47 | `cotroneo2025human` | `grep -n "12.72" lit/converted/cotroneo2025human.md` | verbatim | lines 212 and 214, p. 10 Table V | none |
| V47 | Java human CCN 3.48 against AI 1.83 to 2.35 | `cotroneo2025human` | `grep -n "3.48" lit/converted/cotroneo2025human.md` | verbatim | line 227, p. 11 | none |
| V48 | Average gap NLOC -6.75 and CCN -1.66 | `cotroneo2025human` | `grep -n "6.75" lit/converted/cotroneo2025human.md` | verbatim | line 227, p. 11 Key Finding 3 | none |
| V49 | 507,044 instances: 285,249 Python and 221,795 Java | `cotroneo2025human` | `grep -n "507,044" lit/converted/cotroneo2025human.md` | verbatim | line 98, p. 6 (per-language counts); line 139, p. 7 (total 507,044) | p. 6 also prints 221,796; use 221,795 as in Table II |
| V50 | Quote: "AI models prioritize generating compact code over producing highly structured or richly branched functions" | `cotroneo2025human` | `grep -n "compact code over" lit/converted/cotroneo2025human.md` | verbatim | line 227, p. 11 | none |
| V51 | Zero-shot bug odds ratios vs human 0.008, 0.006, 0.0005 | `santamolison2025llm` | `grep -n "0.0005" lit/converted/santamolison2025llm.md` | verbatim | line 252, p. 8 Table II | none |
| V52 | Code smell odds ratio 3.57 at introductory level | `santamolison2025llm` | `grep -n "3.57" lit/converted/santamolison2025llm.md` | verbatim | line 186, p. 8 Table III; line 173, p. 7 | none |
| V53 | Mann-Whitney U with Cliff's delta and Romano et al. thresholds | `santamolison2025llm` | `grep -n "Mann-Whitney" lit/converted/santamolison2025llm.md` | verbatim | line 100, p. 5 | none |
| V54 | Quote: "may better avoid functional bugs than address structural code quality concerns" | `santamolison2025llm` | `grep -n "structural code quality concerns" lit/converted/santamolison2025llm.md` | verbatim | line 271, p. 9 | none |
| V55 | Task 2 median completion 136 vs 173 min, Wilcoxon p = 0.56, Cliff's delta -0.079 | `borg2026echoes` | `grep -n "-0.079" lit/converted/borg2026echoes.md` | verbatim | line 452, p. 32 | none |
| V56 | Task 1 PMD CyclomaticComplexity mean 0.05 AI-assisted vs 0.38 unassisted | `borg2026echoes` | `grep -n "CyclomaticComplexity" lit/converted/borg2026echoes.md` | verbatim; columns read by position | line 706, p. 48 | none |
| V57 | Task 1 mean added lines 642.74 AI-assisted vs 216.41 unassisted | `borg2026echoes` | `grep -n "642.74" lit/converted/borg2026echoes.md` | verbatim | line 429, p. 31 | not used in the draft paragraph |
| V58 | 80% power only for d ≈ 0.66 with 75 Phase 2 participants | `borg2026echoes` | see V27 | verbatim | line 239, p. 19 | reused from the summary check |
| V59 | No correction for multiple testing | `borg2026echoes` | see V35 | verbatim | line 239, p. 19 | reused from the summary check |
| V60 | Quote: "may reduce complexity but add stylistic clutter" | `borg2026echoes` | see V36 | verbatim | line 684, p. 47 | reused from the summary check |
| V61 | First author employed by CodeScene | `borg2026echoes` | see V38 | verbatim | line 924, p. 66 | reused from the summary check |
| V62 | All four insight keys have a summary file | all | `ls lit/summaries/<key>.md` | present: `he2025speed`, `cotroneo2025human`, `santamolison2025llm`, `borg2026echoes` | `lit/summaries/` | none |
| V63 | Java-only scope of the controlled trial | `borg2026echoes` | `grep -n "might not generalize to algorithmic challenges in C++ or Python" lit/converted/borg2026echoes.md` | verbatim | line 870, p. 61; line 1111, p. 74 ("a small Java web application") | none |
| V64 | Phase 1 was not randomised and the AI group held more Java beginners | `borg2026echoes` | `grep -n "not randomized with respect to AI use" lit/converted/borg2026echoes.md`; `grep -n "more Java beginners" lit/converted/borg2026echoes.md` | verbatim, two passages | line 601, p. 43 (observational); line 196, p. 16 (fewer beginners among non-AI developers); line 355, p. 25 | none |
