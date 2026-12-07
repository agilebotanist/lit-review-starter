# A worked example: one paper through the workflow

One real paper taken through the workflow step by step, with the files the agents wrote.
Read it before your first summary. It shows what good output looks like, what weak output
looks like when it looks good, and which check tells them apart.

The paper is He, Miller, Agarwal, Kästner and Vasilescu, "Speed at the Cost of Quality: How
Cursor AI Increases Short-Term Velocity and Long-Term Complexity in Open-Source Projects",
MSR 2026, [arXiv:2511.04427](https://arxiv.org/abs/2511.04427). It is published under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), which is why its converted text
can be included here. It is the paper the tests use.

| Step | You | Folder | What to look at |
|---|---|---|---|
| 1 | define the thesis: research questions, sections, relevance dimensions | [1-topic](1-topic/README.md) | a filled-in `topic.md` |
| 2 | convert the PDF to Markdown with page markers | [2-convert](2-convert/README.md) | the paper as text, page by page |
| 3 | summarise the paper, a page number on every finding | [3-summarise](3-summarise/README.md) | a good summary and a weak one that looks just as good |
| 4 | score the paper's relevance against your topic | [4-relevance](4-relevance/README.md) | the same paper scored by several agents, and where they differ |
| 5 | verify a summary someone else wrote | [5-verify](5-verify/README.md) | a draft with three planted errors, the corrected draft, the log |

Steps 3 to 5 each end with how the agents and models we tested did on that step: eight
summaries compared in step 3, relevance scores side by side in step 4, and who fixed the
planted errors, and how, in step 5.

Everything was produced on 2026-12-07 by [tests/agent_test.sh](../../tests/agent_test.sh).
The agents' files are kept exactly as they wrote them; only their names changed. In your
own repository they live in the `lit/` tree: the converted paper in `lit/converted/`,
summaries in `lit/summaries/`, the log in `lit/insights/verification.md`. Here each step's
files sit in that step's folder.

## Run the checks yourself

From the root of the starter. The number check on the weak summary:

```bash
uv run .claude/skills/lit-review/scripts/check_numbers.py \
  docs/example/3-summarise/summary_nemotron.md docs/example/2-convert/he2025speed.md
```

The relevance check on a scored summary:

```bash
uv run tests/relevance_check.py docs/example/4-relevance/scored_claude.md \
  docs/example/1-topic/topic.md docs/example/3-summarise/summary_opus.md
```

To repeat the tests with your own agent and model, see [tests/README.md](../../tests/README.md).
