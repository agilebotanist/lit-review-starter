# Tests

Two scripts, run from the repository root.

`bash tests/check_setup.sh` needs no model and no key. It checks that Node.js and uv are
installed, that the agent files are in place, and that paper-search MCP starts and offers
the CrossRef tools. Run it first, and again after copying the files into your thesis
repository.

`bash tests/agent_test.sh <agent> [model]` runs three tasks with one agent in a scratch copy
and checks the results itself, with grep, instead of trusting the agent's report:

| Test | Task | Passes when |
|---|---|---|
| T1 | Quote the PDF rule and name the skill file | the answer mentions converting and `SKILL.md` |
| T2 | Look up DOI 10.1145/3194164.3194186 through paper-search MCP | the answer has the record: Campbell, pages 57-58, Technical Debt; for pi and opencode, whose tool calls the script can read, the record must also appear in a tool result, so an answer from the model's memory fails |
| T3 | Convert arXiv:2511.04427 with page markers and summarise it | at least 10 page markers, a summary of 300-2,500 words with at least 5 page citations, every decimal, comma-grouped number and percentage in the summary found in the converted text (a percentage rounded from a longer one, 14% from 14.12%, gives a warning instead), and no date other than today in the summary or `status.md` (a date the agent did not check is invented); em-dashes give a warning |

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
the agent's permission settings, which is a setup problem, not a model error. Each task may take up to 15 minutes (`AGENT_TIMEOUT` in seconds changes it);
T3 is the slow one. The scratch copy keeps the logs (`t1.log`, `t2.log`, `t3.log`) and the
files the agent wrote.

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

## Results

Runs on 2026-12-07 on a Mac mini M4, from a plain terminal. Time is T1 + T2 + T3 in
seconds. Tokens are in (of which cached) / out, summed over the three tasks as the agent
reports them; for the local model they come from the llama.cpp server log. The check that
the T2 record came from a tool result was added after the pi runs and was applied by hand
to their session records.

| Date | Agent | Model | T1 | T2 | T3 | Time | Tokens in (cached) / out | Notes |
|---|---|---|---|---|---|---|---|---|
| 2026-12-07 | agy | default | pass | pass | pass | 9 + 14 + 94 s | 520k (414k) / 24k | 19 pages, 1,215 words, 34 page citations; every number found in the paper |
| 2026-12-07 | Claude Code 2.1.326 | default | pass | pass | pass | 8 + 11 + 117 s | 1,454k (1,312k) / 13k; $1.66 at API prices | 19 pages, 1,460 words, 67 page citations; "14% to 27%" rounded from "14.12% to 27.22%" (p. 14), a warning; a SETUP line because three commands outside the allowed list were refused (a compound with `echo`, absolute paths, a grep loop) before it used the allowed form |
| 2026-12-07 | opencode 2.4.5 | `opencode/deepseek-v4.1-flash-free` (free inside opencode, no login) | pass | pass | pass | 2 + 10 + 126 s | 664k (570k) / 9.0k | the record came back from the MCP tool; 19 pages, 1,158 words, 45 page citations, every number found, nothing invented (relevance left pending), no em-dashes; one page slip: "25.1%" cited as p. 11, it is on p. 10; no rate limit hit |
| 2026-12-07 | pi 1.8 | `nvidia/thinkingmachines/inkling-2-small` | pass | pass | pass | 32 + 265 + 487 s | 440k (211k) / 6.4k | the record came back from the MCP tool (session checked); 38 page citations, every number found, no invented dates |
| 2026-12-07 | pi 1.8 | `openrouter/nvidia/nemotron-3-ultra-550b-a55b:free` | pass | fail | fail | 6 + 203 + 110 s | 743k (574k) / 9.0k | T2: it never called the DOI lookup, ran only keyword searches, and reported that the DOI "does not exist in CrossRef" (it does); T3: numbers right, but a "checked on 2026-01-26" date no tool produced, 14 page citations, 17 em-dashes. An earlier run the same day passed T2 and also invented research questions and relevance scores for the blank `topic.md` |
| 2026-12-07 | pi 1.8 | local Inkling 2 Mini UD-Q2_K_XL (llama.cpp b12977, 16k context) | pass | fail | fail | 96 + 691 + 246 s | about 14.6k new prompt tokens / 4.2k | T2: empty final answer; T3: converted all 19 pages, then one read of the file made a 20,495-token request, over the 16k window, and pi exited silently; prompt about 28 tok/s, generation about 7.6 tok/s |
