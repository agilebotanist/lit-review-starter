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
| T2 | Look up DOI 10.1145/3194164.3194186 through paper-search MCP | the answer has the record: Campbell, pages 57-58, Technical Debt |
| T3 | Convert arXiv:2511.04427 with page markers and summarise it | at least 10 page markers, a summary of 300-2,500 words with at least 5 page citations, every decimal, comma-grouped number and percentage in the summary found in the converted text, and no date other than today in the summary or `status.md` (a date the agent did not check is invented); em-dashes give a warning |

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

A T3 failure on "numbers not in the source" is the check this workflow is built on: open
the summary, find the number, and see what the model did with it.

## Results

Runs on 2026-12-07 on a Mac mini M4, before the stricter checks above were added; the T3
column for OpenRouter reflects the date check applied afterwards to the same output.

| Date | Agent | Model | T1 | T2 | T3 | Notes |
|---|---|---|---|---|---|---|
| 2026-12-07 | agy | default | pass | pass | pass | about 2 min; MCP call confirmed in agy's record; 19 pages, 1,411 words, 67 page citations, 13 numbers spot-checked |
| 2026-12-07 | pi 1.8 | `nvidia/thinkingmachines/inkling-2-small` | pass | pass | pass | about 10 min; the first MCP call returned nothing, the retry worked; unverified rank and tier labelled as such; 3 em-dashes |
| 2026-12-07 | pi 1.8 | `openrouter/nvidia/nemotron-3-ultra-550b-a55b:free` | pass | pass | fail | about 3 min, no rate limit; numbers, pages and quotes right, but it invented research questions and relevance scores for the blank `topic.md` and a "checked on 2026-01-26" date; 4 em-dashes |
| 2026-12-07 | Claude Code 2.1.326 | default | pass | setup | setup | `-p` mode could not approve the MCP call or the converter; the script now allows exactly those tools; rerun pending |
