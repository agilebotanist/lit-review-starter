# Step 2: search, download, and list what you could not get

With [topic.md](../1-topic/topic.md) filled in, the agent searches with its queries, keeps
the papers that meet its inclusion rules, checks each one through CrossRef before it goes
into `references.bib`, downloads the open-access PDFs, and writes the rest into
`download.md` for you to fetch by hand. Two agents ran this step for one section with the
same prompt:

> Phase 2 of the lit-review workflow, for section 2.5 of lit/topic.md only. Search with the
> queries in lit/topic.md (Tier 1 first; widen only if it gives too little), and choose up to
> 10 papers that meet its inclusion rules. Verify each through CrossRef before adding it to
> lit/references.bib, record each in lit/status.md, download the open-access ones into
> lit/pdfs/ with the naming convention, and list the rest in lit/download.md. Do not convert
> or summarise yet.

Their files, as they wrote them: Claude Code on Opus 5.5 ([status.md](claude/status.md),
[references.bib](claude/references.bib), [download.md](claude/download.md)) and Codex
([status.md](codex/status.md), [references.bib](codex/references.bib),
[download.md](codex/download.md)). The PDFs are not included here; their file names are below.

## What to look at

**`status.md`** is the one table that knows the state of every paper: section, PDF,
converted, summary, BibTeX, relevance. After this step only the first and the BibTeX
columns are filled. Claude Code marked every relevance "provisional, from abstract", which is
honest: nothing has been read yet.

**`references.bib`** holds only entries checked against CrossRef, with the DOI. Claude Code
added a comment where the preprint and the published version differ (He et al. is
arXiv 2025 and MSR 2026).

**`download.md`** is your fetch queue: four columns, Author, Year, Title, URL, highest
priority first, and a "Got it" list below. A URL is never empty: a DOI link, or a Google
Scholar search link when there is no DOI.

**`lit/pdfs/`** gets names that sort by section and say what the paper is:

```
aiqa_01_he2026_cursor_speed_quality.pdf
aiqa_02_cotroneo2025_human_vs_ai_code.pdf
aiqa_03_santamolison2025_llm_vs_human_maintainability.pdf
aiqa_04_borg2026_echoes_maintainability.pdf
aiqa_05_dakhel2023_copilot_asset_liability.pdf
aiqa_06_liu2024_refining_chatgpt_code.pdf
```

## How the agents did

| | Claude Code (Opus 5.5) | Codex (GPT-6 Luna) |
|---|---|---|
| Time | 11 min | 4 min |
| Papers chosen | 9 | 5 |
| Downloaded (open access) | 6 | 1 |
| Left in `download.md` | 3 | 4 |
| DOIs real and matching the entry | 9 of 9 | 5 of 5 |
| Found He et al. 2025 (the paper of steps 3 to 6) | yes | no |

We checked every DOI against CrossRef ourselves: all fourteen exist and match their title,
first author and year. Every download is a real PDF, named by the convention. Both dated
`status.md` with the day of the run.

Three papers were chosen by both: Moradi Dakhel et al. 2023 (Copilot, asset or liability),
Nguyen and Nadi 2022 (Copilot's suggestions), Liu et al. 2024 (quality issues in ChatGPT
code). The rest differ. Claude Code added recent large comparisons of AI and human code
(Cotroneo et al. 2025, Santa Molison et al. 2025, Borg et al. 2026) and He et al.; Codex
added a study of AI-written Python in practice (Rabbi et al. 2024), which fits this thesis
well, and the paper this example thesis itself produced (Totanji et al. 2026). An agent
cannot know which paper is yours: a search on your own topic will find your own work, and
you decide whether it is prior work or the thesis.

Two things went wrong, both quietly:

- **An open-access copy missed.** Codex checked open access through Unpaywall five times,
  yet listed Liu et al. 2024 in `download.md`; it is on arXiv (2307.12596), and Claude Code
  downloaded it from there. Before you fetch a paper by hand, search arXiv for its title.
- **An empty search that was a blocked search.** Codex queried Google Scholar once and got an
  empty list. Google Scholar has no API; the search tool reads its web page, and Google
  blocks automated readers, so "no results" there often means "refused". The workflow now
  keeps agents off Google Scholar: they use Semantic Scholar and CrossRef, and you use
  Google Scholar yourself, in a browser.

## Five more models, same search

On 2026-12-08 we ran the same prompt with five more routes, each in a fresh copy with the
example `topic.md`, told not to download anything (agy was out of quota). We checked every
DOI against CrossRef and every arXiv ID against arXiv, as for the first two.

| Agent and model | Time | Cost | Papers chosen | DOIs and arXiv IDs real and matching | Among the real review's 18 | Found He et al. |
|---|---|---|---|---|---|---|
| Claude Code (Opus 5.5) | 11 min | plan | 9 | 9 of 9 | 2: He, Liu | yes |
| Claude Code (Sonnet 5.5) | 4 min | $0.95 at API prices | 10 | 10 of 10 | 2: He, Horikawa | yes |
| Codex (GPT-6 Luna) | 4 min | free account | 5 | 5 of 5 | 1: Liu | no |
| pi + Inkling 2 Small | 3 min | $0.02 | 10 | 10 of 10 | 2: Pearce, Liu | no |
| pi + DeepSeek V4.1 Flash | 5 min | $0.02 | 10 | 10 of 10 | 1: Horikawa | no |
| pi + Hy4 Flash | 11 min | $0.01 | 10 | 10 of 10 | none | no |
| pi + Qwen4 35B-A3B | 4 min | $0.01 | 6 | 6 of 6 | none | no |

Pi runs went through OpenRouter. Every identifier is real and matches its title, first author
and year: none of the 46 was invented. The runs differ in what they chose, not in whether
it exists.

Seven runs chose 30 different papers. The ones several runs agree on are the obvious
starting set: Yetistiren et al. on Copilot's code quality (five runs, in its 2022 or 2023
version), Cotroneo et al., Santa Molison et al. and Moradi Dakhel et al. (four each), Borg et
al., Liu et al., Fu et al. on Copilot's security weaknesses, Tosi et al. and Fawareh et al.
(three each). Only the two Claude runs found He et al., the paper this example rests on.

Check the venue before you trust a pick. A DOI proves that a paper exists, not that it
belongs in a thesis: two runs chose a paper from a general multidisciplinary journal, and
several chose recent preprints that cannot yet have the citations `topic.md` asks of a
preprint. The CORE portal and SCImago tell you where a venue stands.

## One search is a start, not the review

The real review behind this example has 18 papers in section 2.5. Of the 30 different
papers the seven runs found, four are among them: He et al., Liu et al., Horikawa et al. (the
published version of a preprint the review cites) and Pearce et al. (the conference version
of a study the review cites from its journal reprint). The real section leans on studies of
LLM refactoring, which no run searched for, because the queries in `topic.md` do not ask
for them. The first two agents' picks are defensible, well-cited and
relevant. They are a different starting set, not a wrong one.

What makes a review complete is not one good search: it is the anchors you name in
`topic.md`, the queries you sharpen after reading the first papers, and snowballing from
their references. Each round goes through this step again, and each paper through
`status.md`.
