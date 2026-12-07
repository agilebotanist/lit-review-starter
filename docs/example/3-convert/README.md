# Step 3: convert with page markers

[he2025speed.md](he2025speed.md) is the paper as Markdown, written by the agent with
`convert_pdf.py`. Search it for `<!-- page 7 -->`: every page starts with such a marker,
so a number found by grep can be traced to its page, and every page citation in a summary
can be checked. This is why the workflow never reads a PDF directly: in plain extracted
text, "p. 7" cannot be verified.

```bash
uv run .claude/skills/lit-review/scripts/convert_pdf.py lit/pdfs/he2025speed.pdf lit/converted/he2025speed.md
```

What survives and what does not:

- tables come out as Markdown tables, and their numbers are exact;
- formulas come out garbled (the estimator on p. 6 is hard to read);
- two-column pages are sometimes interleaved: on p. 16 a sentence is split by text from the
  other column, so a correct quotation of it will not be found by a plain search. When a
  check fails on such a page, open the PDF page before you call the quote wrong.

The attribution line at the end of the file was added for this example; the rest is as the
converter wrote it.

## How the agents did

All of them did the same. In all 23 summary-test runs where the converter could run, across
every agent and model we tested, the paper came out with all 19 page markers, including the
local models that later ran out of time. The converter does the work here, not the model;
what an agent must get right is to run it instead of reading the PDF.

In two early runs the test's own permission settings blocked the converter (fixed since).
Both times Claude Code stopped and said the command needed approval, instead of reading the
PDF another way and summarising that. That is the right failure: it leaves nothing that
looks checkable and is not.
