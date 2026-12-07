# Thesis literature review

This repository holds one thesis and its literature review. The workflow is the
`lit-review` skill: read `.claude/skills/lit-review/SKILL.md` before any work in `lit/`.
Claude Code and opencode load it as a skill on their own; other agents read it from that
path.

## Rules

- Read `lit/topic.md` before any literature task. If it still has placeholders, fill it
  with the student first: research questions, chapter section map, topic codes.
- Never read a PDF directly. Convert it first, with page markers, then read the Markdown:
  `uv run .claude/skills/lit-review/scripts/convert_pdf.py lit/pdfs/<file>.pdf`
  (writes `lit/converted/<file>.md` with `<!-- page N -->` before each page).
- Every finding and quote in a summary carries a page number.
- No BibTeX entry without checking it through paper-search MCP (`search_crossref` or
  `get_crossref_paper_by_doi`). Without MCP, query CrossRef directly:
  `curl -s https://api.crossref.org/works/<DOI>`. Never copy metadata from a PDF title page.
- No insight claim reaches the thesis without a row in `lit/insights/verification.md`.
  Check by grep and DOI lookup first; ask another model only for what grep cannot settle.
- Update `lit/status.md` in the same turn as the work it records.
- Drafts in `work/` are the student's to rewrite. Do not present generated paragraphs as
  final text.

## Writing

Thesis text, summaries and insights are in English. Plain academic prose: no em-dashes,
no emoji, no bullet lists that open every item with a bolded phrase, no "delve",
"leverage", "robust" or "comprehensive".
