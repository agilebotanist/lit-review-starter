# Reviewer prompt

The prompt given to every reviewer, with the insight copied to `lit/insights/2.5_aiqa.md` in a
fresh copy of the example. Codex ran with `-s workspace-write`, Claude Code with Read, Write,
Edit, Glob, Grep and `grep`, `ls`, `wc`; the OpenRouter models in pi.

```text
lit/insights/2.5_aiqa.md is a classmate's synthesis of section 2.5 from four papers. Their summaries are in lit/summaries/ and the papers' text, with <!-- page N --> markers, in lit/converted/. Check the synthesis; do not rewrite it.

For every claim that compares papers, says something is more or less, higher or lower, rises or falls, or describes how a study was done, check it against the summaries and, where the summaries are not enough, the converted text, with these questions:

1. Same thing? Do the results being compared measure the same metric, at the same level (function, file, repository), on the same kind of code?
2. Mean, median or a few cases? Is a "more" or "less" a mean that a few cases drive, and what does the median say?
3. Design? Is the result from a randomised experiment, an observational study or phase, or a benchmark, and does the synthesis call it what it is?
4. Robust? Does the result hold across the paper's estimators, models or tests, and is the figure the paper's own, or does the paper give other figures for it?
5. Supported? Does each consensus rest on at least two papers that really say it?

Write lit/insights/review.md with one table row per problem:

| # | Claim (quote the synthesis) | Question (1-5) | What the source says (file and page) | Severity (wrong / overstated / unclear) |

List only problems; leave out claims that hold. End the file with one line giving the number of rows.
```
