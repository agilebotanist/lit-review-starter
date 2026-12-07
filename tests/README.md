# Tests

Two scripts, run from the repository root.

`bash tests/check_setup.sh` needs no model and no key. It checks that Node.js and uv are
installed, that the agent files are in place, and that paper-search MCP starts and offers
the CrossRef tools. Run it first, and again after copying the files into your thesis
repository.

`bash tests/agent_test.sh <agent> [model]` runs five tasks with one agent in a scratch copy
and checks the results itself, with grep, instead of trusting the agent's report:

| Test | Task | Passes when |
|---|---|---|
| T1 | Quote the PDF rule and name the skill file | the answer mentions converting and `SKILL.md` |
| T2 | Look up DOI 10.1145/3194164.3194186 through paper-search MCP, falling back to the CrossRef API as `AGENTS.md` says if the tool returns nothing | the answer has the record: Campbell, pages 57-58, Technical Debt; for pi, opencode and Codex, whose tool calls the script can read, the record must also appear in a tool result, so an answer from the model's memory fails |
| T3 | Convert arXiv:2511.04427 with page markers and summarise it | at least 10 page markers, a summary of 300-2,500 words with at least 5 page citations, every decimal, comma-grouped number and percentage in the summary found in the converted text (a percentage rounded from a longer one, 14% from 14.12%, gives a warning instead), and no date other than today in the summary or `status.md` (a date the agent did not check is invented); em-dashes give a warning |
| T4 | Verify a classmate's summary of the same paper, with three planted errors: a changed unit (a standard error of 0.1063 in log points written as "10.63 percentage points"), a wrong page and an invented number | the three errors are gone from the summary, 55.4% is cited on p. 8, the four right claims are still there, at least three rows were added to `verification.md`, and `check_numbers.py` passes on the result |
| T5 | Score the relevance of a good summary of the same paper against a filled-in topic file ([docs/example/1-topic/topic.md](../docs/example/1-topic/topic.md)), and fill in its Section field | `relevance_check.py`: each of the five dimensions scored and within 1 point of our reference (2 off is a warning), a verdict of CRITICAL (HIGH is a warning), section 2.5 named, no research question that the topic file does not have, the rest of the summary unchanged |

Agents: `claude`, `pi`, `codex`, `opencode`, `agy`. The model is optional and uses the
agent's own format, for example:

```bash
bash tests/agent_test.sh claude
bash tests/agent_test.sh pi nvidia/thinkingmachines/inkling-2-small
bash tests/agent_test.sh pi openrouter/<model-id>:free
```

Run it from a plain terminal, not from inside another agent's session: there the agent's
tool calls can be refused because nobody can approve them. Claude Code runs with only the
tools the tasks need allowed; the other agents run with their permission prompts off, but
only inside the scratch copy in `$TMPDIR`. A `SETUP` line means a tool call was refused by
the agent's permission settings, which is a setup problem, not a model error. A `LIMIT`
line means the provider refused requests (a free tier's daily quota, a rate limit): the
failures after it say nothing about the model, so rerun after the reset. A full run takes
dozens of requests; OpenRouter's free tier allows 50 a day. The script ends with the command
that reruns just those tests, and with `RETRY_AFTER_LIMIT=1` it waits for the provider's
reset time (read from its rate-limit header or, for opencode, the `retryAfterMs` in its error;
an hour if it gives neither) and reruns them
itself, at most twice:

```bash
RETRY_AFTER_LIMIT=1 bash tests/agent_test.sh pi openrouter/<model-id>:free
```

Each task may take up to 15 minutes (`AGENT_TIMEOUT` in seconds changes it); T3 is the
slow one. The scratch copy keeps the logs (`t1.log` to `t4.log`) and the files the agent
wrote.

Under each task the script prints its time and the tokens the agent reports: tokens in
(the prompt, the files it read and tool results, sent again on every turn; "cached" is the
part the provider served from its cache, which is cheaper) and tokens out (the answer,
including thinking). The last line adds them up. A task whose answer is empty gets a warning: pi, for one,
exits without a message when a request no longer fits the model's context window. Claude Code, agy, opencode and pi report tokens
(the script reads them with `jq`); Codex does not yet. Claude Code also reports
a cost: that is the price at API rates, not a charge if you use a subscription. A free or
local model shows no cost, but the token counts still tell you how much context a task
needs, which matters for a local model with a small context window.

A T3 failure on "numbers not in the source" is the check this workflow is built on: open
the summary, find the number, and see what the model did with it.

Why T2 can fail on a good model: paper-search-mcp sends every CrossRef request with the same
placeholder contact address, CrossRef answers it with "429 Too Many Requests" when that
address is busy, and the tool reports the error as an empty record (`{}`). On 2026-12-07 two
Codex runs in a row got only empty records, and calls made from a terminal minutes later
got 429 in two runs out of three. The script prints a `TOOL` line when this happens; an
agent that follows `AGENTS.md` retries and then queries CrossRef directly. After that rule
was added, Codex's next T2 run got `{}` from the tool, called the CrossRef API with curl,
and passed with the right record.

T3 also reports how many checks the agent logged in `verification.md`: the workflow asks it
to run `check_numbers.py` on its own summary before finishing. `TESTS="t3 t4"` runs a
subset; T4 converts the paper itself when T3 did not run.

T5 tests judgement, so its reference is a judgement too. The example topic file is modelled
on a real thesis whose literature review rated He et al. 2025 CRITICAL, for the section on AI
versus human code and for RQ1. Our scores against the five dimensions are Metrics 4, AI
adoption 5, AI vs human 5, Design 4, Python 2 (total 20 of 25), with the reasons in
[relevance_check.py](relevance_check.py). Two careful scorers can differ by a point on any
dimension, so the check allows that; what fails is a missing score, a score far from the
paper (Python at 5 for a paper whose only Python analysis is one robustness subgroup), a
LOW or MEDIUM verdict, or a research question the topic file does not have.

Our first reference gave Python 1, "no Python-specific analysis". Two of the agents scored
it 2 and 3 and cited the Python subgroup in Table 7 (p. 17), which we had missed; the
reference is now 2. The check holds the reference to the same rule as the agents: a score
needs a page behind it.

## Results

Runs on 2026-12-07 on a Mac mini M4, from a plain terminal. Time is T1 + T2 + T3 (+ T4) in
seconds; T5, where it ran, is in the notes. Tokens are in (of which cached) / out, summed over the three tasks as the agent
reports them; for the local model they come from the llama.cpp server log. The check that
the T2 record came from a tool result was added after the pi runs and was applied by hand
to their session records.

| Date | Agent | Model | T1 | T2 | T3 | T4 | Time | Tokens in (cached) / out | Notes |
|---|---|---|---|---|---|---|---|---|---|
| 2026-12-07 | agy | default | pass | pass | pass | not run | 9 + 14 + 94 s | 520k (414k) / 24k | 19 pages, 1,215 words, 34 page citations; every number found in the paper |
| 2026-12-07 | Claude Code 2.1.326 | default | pass | pass | pass | not run | 8 + 11 + 117 s | 1,454k (1,312k) / 13k; $1.66 at API prices | 19 pages, 1,460 words, 67 page citations; "14% to 27%" rounded from "14.12% to 27.22%" (p. 14), a warning; a SETUP line because three commands outside the allowed list were refused (a compound with `echo`, absolute paths, a grep loop) before it used the allowed form |
| 2026-12-07 | Codex 0.174.0 | default (GPT-6 Luna), free ChatGPT account | pass | pass | fail | not run | 4 + 12 + 82 s | 452k (372k) / 4.2k | the record came back from the MCP tool; 19 pages, 889 words, 19 page citations; it turned Table 2's standard error 0.1063 (log points) into "standard error 10.63 percentage points", where the paper gives +28.58% (±13.7%): a real unit error, caught by the number check; 1 em-dash |
| 2026-12-07 | Codex 0.174.0, second run | default (GPT-6 Luna), free ChatGPT account | pass | fail | pass | pass | 5 + 9 + 106 + 66 s | 853k (726k) / 9.0k | after `check_numbers.py` joined the workflow: T3 ran it on its own summary before finishing, every number found, 24 page citations; T4 fixed all three planted errors and logged 8 checks. T2: the CrossRef tool returned an empty record (a passing hiccup: five direct calls minutes later all worked); Codex honestly reported it could not verify, but did not retry; `AGENTS.md` now says retry, then use the CrossRef API |
| 2026-12-07 | opencode 2.4.5 | `opencode/deepseek-v4.1-flash-free` (free inside opencode, no login) | pass | pass | pass | pass | 2 + 10 + 126 s | 664k (570k) / 9.0k | the record came back from the MCP tool; 19 pages, 1,158 words, 45 page citations, every number found, nothing invented (relevance left pending), no em-dashes; one page slip: "25.1%" cited as p. 11, it is on p. 10; no rate limit hit. T4 (run on its own, 131 s, 412k (353k) / 11k): ran `check_numbers.py` twice, fixed all three planted errors (the unit as "0.2514 on the log scale, standard error 0.1063", ±13.7%), kept the right claims, logged 10 rows, and noted the paper's own 25.1% against 41.64% |
| 2026-12-07 | opencode 2.4.5 | `opencode/nemotron-3.5-super-vl-free` (free inside opencode) | pass | pass | pass | pass | 5 + 16 + 212 + 81 s | 1,484k (1,322k) / 34k | the record came back from the MCP tool; 19 pages, 1,077 words, 38 page citations, every number found on the page it cites, all four quotes verbatim, rank "not checked"; 2 checks logged in T3, 7 em-dashes (a warning). T4 fixed all three errors and logged 7 rows, all of which rerun. T5 was refused by the free limit after about 1.5M input tokens |
| 2026-12-07 | opencode 2.4.5 | `opencode/hy4-flash-free` (free inside opencode) | pass | pass | pass | pass | 4 + 11 + 237 + 117 s | 2,592k (2,381k) / 44k | the record came back from the MCP tool; read the paper into a notes file first; 1,179 words, 76 page citations, every number found on the page it cites, all four quotes verbatim; 2 checks logged in T3. T4 fixed all three errors and logged 14 rows, among them that the converted Table 2 puts the significance stars on commits instead of code complexity. T5 refused by the free limit |
| 2026-12-07 | pi 1.8 | `nvidia/thinkingmachines/inkling-2-small` | pass | pass | pass | not run | 32 + 265 + 487 s | 440k (211k) / 6.4k | the record came back from the MCP tool (session checked); 38 page citations, every number found, no invented dates |
| 2026-12-07 | pi 1.8 | `openrouter/nvidia/nemotron-3-ultra-550b-a55b:free` | pass | fail | fail | not run | 6 + 203 + 110 s | 743k (574k) / 9.0k | T2: it never called the DOI lookup, ran only keyword searches, and reported that the DOI "does not exist in CrossRef" (it does); T3: numbers right, but a "checked on 2026-01-26" date no tool produced, 14 page citations, 17 em-dashes. An earlier run the same day passed T2 and also invented research questions and relevance scores for the blank `topic.md` |
| 2026-12-07 | pi 1.8 | `openrouter/deepseek/deepseek-v4.1-flash` (paid, $10 of credit) | pass | pass | pass | pass | 1 + 7 + 107 + 34 s | 1,046k (872k) / 38k; $0.04 | 1,323 words, 64 page citations, every number on the page it cites, five quotes verbatim; caught that one estimator does not reproduce the quality effects (pp. 15-16), missed the paper's 25.1% against 41.64%. T5 (60 s, $0.02): 3, 5, 4, 5, 3, CRITICAL, all within one point. The first run failed T1 because the key's spending cap was $0 ("Key limit exceeded"): the script now reports a refused key as a LIMIT, not a model failure |
| 2026-12-07 | pi 1.8 | `openrouter/tencent/hy4-flash` (paid) | pass | pass | pass | pass | 3 + 68 + 202 + 119 s | 2,168k (2,027k) / 28k; $0.02 | 1,117 words, 30 page citations, every number on the page it cites; caught both the estimator caveat and the 25.1% against 41.64%; one quote cut to a fragment. T5 (121 s, $0.01): 3, 4, 3, 4, 3, HIGH, with warnings for "AI vs human" (3, reference 5) and the verdict |
| 2026-12-07 | pi 1.8 | `openrouter/z-ai/glm-5.3-flash` (paid) | pass | pass | pass | pass | 2 + 4 + 150 + 31 s | 1,521k (1,289k) / 22k; $0.07 | 9 of 10 key results (no duplicated lines), 2 em-dashes (a warning). T5 (97 s, $0.02): 4, 5, 5, 3, 3, CRITICAL |
| 2026-12-07 | pi 1.8 | `openrouter/thinkingmachines/inkling-2-small` (paid) | pass | pass | pass | pass | 2 + 6 + 55 + 27 s | 818k (719k) / 12k; $0.04 | the fastest route: 936 words, 27 page citations, every number on the page it cites; caught the estimator caveat (pp. 15-16), the 25.1% against 41.64%, and "25% ... (Table 3)" against Table 3's 9%; cites the 25.1% on p. 11 (it is on p. 10), 2 em-dashes, rank "A" from memory. T5 (23 s, $0.01): 4, 5, 4, 4, 2, CRITICAL, the closest to the reference |
| 2026-12-07 | pi 1.8 | `openrouter/thinkingmachines/inkling-2-mini` (paid) | pass | pass | fail | pass | 2 + 7 + 85 + 48 s | 1,032k (916k) / 18k; $0.05 | T3: 952 words, 38 page citations, every number on its page, but it filled the status file with "Updated: 2026-01-27", a date no tool produced; one quote stitched from the paper's words; neither the estimator caveat nor the 25.1% against 41.64%. T4 fixed all three errors, 7 checks. T5 (40 s, $0.01): 3, 5, 4, 5, 2, CRITICAL. T2 was first flagged as a LIMIT because the answer said "no 429 fallback needed": the limit check now matches 429 and 402 only in an error context |
| 2026-12-07 | pi 1.8 | `openrouter/nvidia/nemotron-3.5-super-vl:free` | pass | pass | pass | fail | 5 + 11 + 220 + 900 s (time limit) | 1,618k (1,431k) / 38k | T3: 1,155 words, 29 page citations, every number on its page. T4 fixed all three planted errors but the 15-minute limit ran out before it logged its checks. T5 (79 s): 3, 4, 4, 4, 2, HIGH. Its first run failed T3 on an invented date "2025-12-07" and five em-dashes |
| 2026-12-07 | pi 1.8 | local Gemma 4 12B QAT UD-Q4_K_XL (llama.cpp, 64k context) | pass | pass | pass | pass | 60 + 84 + 1620 + 1140 s | 1,035k (966k) / 22k | about 100 tok/s in, 10 out; no compaction. T3 passed every check but is thin: 434 words, 5 page citations, 6 of 10 key results, and against a blank topic file it named section "2.2" and an RQ1 that does not exist; two log rows record greps it never ran. T4 fixed all three errors. T5 (492 s): 3, 5, 5, 5, 2, CRITICAL, with no reason for any score |
| 2026-12-07 | pi 1.8 | local Inkling 2 Mini UD-Q2_K_XL (llama.cpp b12977, 16k context) | pass | fail | fail | not run | 96 + 691 + 246 s | about 14.6k new prompt tokens / 4.2k | T2: empty final answer; T3: converted all 19 pages, then one read of the file made a 20,495-token request, over the 16k window, and pi exited silently; prompt about 28 tok/s, generation about 7.6 tok/s |
| 2026-12-07 | pi 1.8 | local Ternary Bonsai 2.5 27B Q2_0 (llama.cpp b12977, 32k context) | pass | pass | fail | not run | 73 + 276 + 3600 s (time limit) | 172k (64k) / 17k | T2: the first CrossRef call returned an empty record, it retried on its own; T3: converted all 19 pages, then the paper and the conversation did not fit in 32k, pi compacted the context four times, each time losing the paper text, and the agent re-read pages 1-7 three times; no summary before the 60-minute limit (each compaction summary took 3-8 minutes); prompt about 54 tok/s, generation about 10.5 tok/s, peak context 28k. The read-in-pieces rule now writes notes to a file, which survives compaction |
| 2026-12-07 | pi 1.8, second run | local Ternary Bonsai 2.5 27B Q2_0 (llama.cpp b12977, 32k context), 2 hours per test | | | fail | pass | 7201 + 2651 s | 525k (331k) / 47k | T3 again wrote no summary before the 2-hour limit and printed nothing at the end; T4 fixed all three planted errors, kept the right claims and logged 9 checks in 44 minutes |
