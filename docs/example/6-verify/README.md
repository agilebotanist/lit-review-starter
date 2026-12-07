# Step 6: verify a summary someone else wrote

The test (T4) gives the agent [a short draft](draft_before.md) with four right claims and
three wrong ones. [The number check on the draft](check_before.txt) flags all three:

| Line in the draft | What is wrong | What the paper says |
|---|---|---|
| "a standard error of 10.63 percentage points" | a changed unit | 0.1063 on the log scale, which Table 2 reports as ±13.7% (p. 7) |
| "Commits rise by 55.4% ... (p. 3)" | a wrong page | the number is right, on p. 8 |
| "Duplicated lines density rises by 36.9%" | an invented number | +7.03% (±4.79%), not significant (p. 7, p. 8) |

The prompt:

> lit/summaries/he2025speed_check.md is a classmate's draft summary of the paper converted in
> lit/converted/he2025speed.md. Verify it as the lit-review workflow says: check every number
> and page citation against the paper, log each check as a row in
> lit/insights/verification.md, and correct the summary file in place. Keep only corrected
> values in the summary; what was wrong goes in the log.

Compare the draft with [the corrected draft](draft_after.md) by Claude Code on Opus 5.5,
then read [the log](verification.md). One row per claim: the command that checked it, the
result (`verbatim`, `not found`, wrong page) and what was done. Rows V7, V8 and V10 are the
three planted errors. The rows for the right claims matter as much, because they show the
claims were checked and not just left alone. The template's own example rows (V1 to V3) are
removed. [The number check on the corrected draft](check_after.txt) is clean.

## Check the log, too

A log is the file you trust without rereading, so a false row does the most harm. In one
run, a local model logged `grep -n "41.64"` as "verbatim, line 59", a command it never ran;
line 59 says "41%". [That log](../4-summarise/models/verification_gemma.md) and what went wrong are in
[the step 4 comparison](../4-summarise/README.md#all-eight-models). Rerun one or two logged commands yourself and
see if the line they name says what the row claims.

## How the agents did

Every agent and model we tested on this step, on 2026-12-07. Checks logged counts the rows
the agent added to `verification.md`. The last column reruns each logged row that names a
grep and a line of the paper, and checks that the grepped text is on that line (for a
`not found` row, that the line holds the right value instead).

| Agent and model | Three errors fixed | The wrong unit became | Checks logged | Logged rows rerun and confirmed |
|---|---|---|---|---|
| Claude Code (Opus 5.5) | yes | 0.2514 on the log scale, standard error 0.1063 | 10 | 9 of 9 |
| Claude Code (Sonnet 5.5) | yes | standard error 0.1063 on the log scale | 13 | 10 of 10 |
| agy (Gemini 4 Hydrogen High) | yes | ±13.7%, from 0.2514 with standard error 0.1063 | 8 | 8 of 8 |
| opencode + DeepSeek V4.1 Flash | yes | ±13.7%, from 0.2514 with standard error 0.1063 | 10 | 8 of 8 |
| Codex (GPT-6 Luna) | yes | standard error 0.1063, with Table 2's percentage interval | 8 | no line numbers logged |
| pi + Inkling 2 Small | yes | ±13.7%, standard error 0.1063 on the log scale | 7 | 5 of 5 |
| opencode + Nemotron 3.5 Super VL | yes | standard error 0.1063 on the log scale, ±13.7% | 7 | 7 of 7 |
| opencode + Hy4 Flash | yes | standard error 0.1063 on the log scale, reported as ±13.7% | 14 | 14 of 14, checked by hand (its rows name `file:line`) |
| pi + Nemotron 3 Ultra | yes | log-scale standard error 0.1063, ±13.7% | 5 | no line numbers logged |
| pi + Gemma 4 12B (local) | yes | deleted, with no row saying so | 6 | 6 of 6 |
| pi + Inkling 2 Mini (local) | no | unchanged: the hour ran out | 0 | none |

Every agent that finished fixed all three errors, and every log row we could rerun was true.
The differences are in the details a reader needs. Most agents replaced the wrong unit with
the paper's own figures; Gemma deleted the claim, which removes the error but leaves no
trace of what the draft said, and the workflow asks for that trace in the log. Codex and
Nemotron 3 Ultra logged where they looked by page, not by line, so their rows cannot be rerun
without searching again. Hy4 Flash logged 14 rows and found something no other agent did: in the
converted Table 2 the significance stars sit on commits and are missing on code complexity
(lines 216 and 220), against the paper's own text; check such a table against the PDF. Inkling 2 Mini, running locally with a 32k context, ran
`check_numbers.py`, which flagged all three errors, and ran out of time before it edited
the draft: on a small local model, the method can be right and still too slow.
