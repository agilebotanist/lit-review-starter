# Verification log

Every load-bearing claim in `insights/` (each number, each quote, each "X shows Y") gets one
row before it reaches the thesis, and so does every number `scripts/check_numbers.py` flags
in a summary. Check deterministically first: grep the converted text,
resolve the DOI. A second model from another vendor only for what grep cannot settle.

One fact per row: a number and the definition of its metric are two rows, each with its
own page. Grep the claim's number or key word to find the passage, then read the hit:
`verbatim` (the passage says it as written) · `partial` (paraphrased or rounded: fix the
wording to match the source) · `not found` (no passage: give a second model the section the
summary cites, or reread it, then rewrite or drop). Result of a DOI lookup: `match` or `mismatch` (authors,
title, year). Nothing `not found` or `mismatch` is kept on trust.

| # | Claim | Key | Check | Result | Where | Action |
|---|-------|-----|-------|--------|-------|--------|
| V1 | Code Complexity +41.64% after Cursor adoption | `he2025speed` | `grep -n "41.64" lit/converted/he2025speed.md` | verbatim | line 59, p. 2 | none |
| V2 | Static analysis warnings +30.3% after Cursor adoption | `he2025speed` | `grep -n "30.3" lit/converted/he2025speed.md` | verbatim | line 59, p. 2 | none |
