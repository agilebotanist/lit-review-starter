# 7. The result: one paragraph of the chapter

Everything before this folder exists to produce text like the paragraph below: a few
sentences that draw a conclusion from several papers, with a page for every number. A
literature review is an argument for the thesis's contribution, not a list of summaries.

This is section 2.5 of the example thesis (AI-assisted against human-written code), built
from the four summaries in [5-synthesise](../5-synthesise/README.md). It started as the
draft paragraph at the end of Opus's insight ([insight_opus.md](../5-synthesise/insight_opus.md)).
We checked every number in it against the converted text, applied what the reviewers
flagged, and rewrote it by hand. In your thesis this last step is yours: the agent drafts,
you decide what the paragraph argues.

## The paragraph

Each sentence does one of five jobs, marked here in brackets after it. The slides
highlight them in colour.

> Empirical comparisons of AI-assisted and human-written code disagree about complexity, and
> most of the disagreement follows from what is measured and at which level. [claim] When AI
> code is generated in isolation and measured per function, it is smaller and less branched
> than the human code it replaces. Across 507,044 programming tasks, each with a human
> implementation and three generated ones, the generated Python functions averaged 4.47 to
> 6.89 lines of code and a cyclomatic complexity of 1.84 to 2.47, against 12.72 and 3.97 for
> the human originals [@cotroneo2025human, pp. 7, 10]. [evidence] In the first phase of a
> Java experiment, AI-assisted solutions triggered fewer cyclomatic complexity violations on
> average [@borg2026echoes, p. 48]; participants chose whether to use AI in that phase, so
> the comparison is observational [@borg2026echoes, p. 43]. [evidence, how it was measured]
> When AI use is observed in real projects over time, the measure changes as well as the
> result. Across 806 open-source repositories that adopted the Cursor assistant, the
> cognitive complexity of the whole codebase rose by 41.64% relative to matched
> non-adopters [@he2025speed, pp. 5, 7]. [evidence] This is a different metric at a different
> level from the per-function cyclomatic figures, so the two results do not contradict each
> other. Codebase growth absorbs most of the rise: in the authors' dynamic model about 9%
> remains [@he2025speed, p. 8], and the estimate loses significance under an alternative
> estimator [@he2025speed, p. 16]. [how it was measured] None of these studies measures the
> Maintainability Index, none studies student projects, and only one follows repositories
> in their own history. [gap] This thesis therefore measures the Maintainability Index on
> student repositories, and for RQ1 reports per-function cyclomatic complexity next to
> repository totals normalised by size, so that a change in how complex the code is can be
> told apart from a change in how much code there is. [this thesis]

The short version on the slides keeps one sentence of each kind:

> Studies disagree on whether AI-assisted code is more complex, and the disagreement follows
> what is measured, and where. Per function, generated Python code has a cyclomatic
> complexity of 1.84 to 2.47, against 3.97 for the human original (Cotroneo et al. 2025,
> p. 10). Java solutions written with AI break fewer cyclomatic-complexity rules on average,
> but in a phase where participants chose to use AI, so the comparison is observational
> (Borg et al. 2026, pp. 43, 48). Across 806 repositories that adopted Cursor, complexity
> rose by 41.64% (He et al. 2025, p. 7), but that is the cognitive complexity of the whole
> codebase (p. 5), and about 9% remains once code growth is modelled (p. 8). None of these
> studies measures the Maintainability Index or student projects, so this thesis measures
> both on student repositories, and reports complexity per function and per repository,
> normalised by size.

## Where each sentence came from

| Sentence | From | Checked against |
|---|---|---|
| The disagreement follows what is measured and where | the insight's Contradictions table, "Same measure?": no | the three rows below |
| 1.84 to 2.47 against 3.97, 507,044 tasks | summary of `cotroneo2025human`, Findings | converted text p. 10, Table V; p. 7 for the tasks |
| Fewer cyclomatic complexity violations, observational | summary of `borg2026echoes`, Findings and Method | p. 48, Table 12 (means 0.05 and 0.38, median 0 in both); p. 43 |
| +41.64%, cognitive, about 9%, alternative estimator | summary of `he2025speed`, Findings and Limitations | p. 5 (the metric), p. 7, Table 2, p. 8, p. 16, Table 6 |
| No Maintainability Index, no student projects | the insight's Gaps table | the Method sections of the three summaries |
| This thesis measures the MI on student repositories, per function and per repository | the insight's Adopt, adapt, avoid; RQ1 and the hypothesised contribution in [topic.md](../1-topic/topic.md) | your decision |

## What checking changed

| Before | Found by | After |
|---|---|---|
| Opus's draft: "507,044 human-written Python and Java functions" | the DeepSeek and GLM reviews of Opus's insight | "507,044 programming tasks, each with a human implementation and three generated ones" (p. 7) |
| Opus's draft: "Read together, these studies suggest that AI assistance lowers complexity per unit of code while increasing the amount of code" | the Codex review: the findings "differ in level and in the complexity construct" | "This is a different metric at a different level ... so the two results do not contradict each other" |
| A published related-work section on the same topic: "a persistent ~30% rise in static-analysis warnings and ~41% in complexity" | following the claim back to the page (step 6) | "the cognitive complexity of the whole codebase rose by 41.64%" (pp. 5, 7) |

The first two were caught by a second model in a few minutes. The third was in a paper that
passed peer review: "complexity" next to studies of cyclomatic complexity reads as the same
quantity, and nothing short of opening He et al. p. 5 shows that it is not.

## Check it yourself

Every number above is in the converted text of its paper. For He et al., whose text is in
[3-convert](../3-convert/README.md):

```bash
grep -n "41.64\|cognitive complexity\|9% baseline" docs/example/3-convert/he2025speed.md
```
