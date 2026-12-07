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
| V4 | summary `he2025speed_check.md`: code complexity +41.64% | `he2025speed` | `grep -n "41.64" lit/converted/he2025speed.md` | verbatim | line 220, p. 7 Table 2 | none |
| V5 | summary: static analysis warnings +30.26% | `he2025speed` | `grep -n "30.26" lit/converted/he2025speed.md` | verbatim | line 218, p. 7 Table 2 | none |
| V6 | summary: lines added +28.58% | `he2025speed` | `grep -n "28.58" lit/converted/he2025speed.md` | verbatim | line 217, p. 7 Table 2 | none |
| V7 | summary: lines added standard error "10.63 percentage points" | `he2025speed` | `check_numbers.py`: NOT FOUND, same digits as 0.1063; `grep -n "0.1063"` | not found | line 217, p. 7 Table 2 | wrong scale: 0.1063 is the standard error of the log-scale estimate 0.2514, not percentage points; the table gives ±13.7% on the percentage scale (consistent with 100·e^0.2514·0.1063 = 13.67, computed). Summary now states 0.1063 (log scale) and ±13.7% |
| V8 | summary: commits +55.4% in the first month, cited p. 3 | `he2025speed` | `check_numbers.py`: WRONG PAGE; `grep -n "55.4%"` | verbatim, wrong page | line 276, p. 8 (horizon-average estimate, Figure 3) | page corrected from p. 3 to p. 8; added that the average commits effect is +2.63%, not significant (line 216 p. 7; line 263 and 276 p. 8), so the 55.4% is not read as the overall effect |
| V9 | summary: lines added +281.3% in the first month | `he2025speed` | `grep -n "281.3"` | verbatim | line 276, p. 8 | none |
| V10 | summary: duplicated lines density "+36.9%" | `he2025speed` | `check_numbers.py`: NOT FOUND; `grep -n "Duplicated Lines Density"` | not found | line 219, p. 7 Table 2: +7.03% (±4.79%) | corrected to +7.03% (±4.79%) |
| V11 | duplicated lines density effect is not significant | `he2025speed` | `grep -n "insignificant"` | verbatim | line 277, p. 8: "The effect on duplicate line density is insignificant" | added to the summary. Note: the converted Table 2 shows ∗∗∗ beside 0.0679 because the PDF conversion shifted the significance stars; trust the p. 8 text, not the stars in `converted/` |
| V12 | summary: matched control group of 1,380 repositories | `he2025speed` | `grep -n "1,380"` | verbatim | line 59, p. 2 | none |
| V13 | V1, V2 grep paths name `lit/converted/aiqa_16_he2025_*.md`, which does not exist | `he2025speed` | `ls lit/converted/` | not found | only `he2025speed.md` exists | V1 rechecked as V4 against the existing file; V2 still holds (line 144, p. 5 of `he2025speed.md`) |
