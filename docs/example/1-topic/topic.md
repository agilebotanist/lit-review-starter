# Literature parameters: example thesis

A filled-in example, for the worked example and test T5. It is modelled on a real review: a
bachelor thesis on the structural quality of Python code written before and after AI
assistants became common, whose literature review cited He et al. 2025.

## Thesis

| Field | Value |
|---|---|
| Title | Structural Quality of AI-Assisted and Traditionally Written Python Projects |

## Research questions

The study compares student project repositories from three yearly cohorts (2024, 2025,
2026); the cohort year stands in for AI adoption, since individual AI use was not observed.

| # | Question |
|---|---|
| RQ1 | How do repository-level Python metrics differ across the 2024, 2025 and 2026 cohorts? |
| RQ2 | Are the year-over-year shifts statistically significant? |

## Objectives

| # | Objective | Focus |
|---|---|---|
| O1 | Justify the metric suite as a valid lens on Python structural quality | LOC, cyclomatic complexity, Halstead effort, Maintainability Index |
| O2 | Support cohort year as a proxy for AI adoption | adoption studies of AI coding tools |
| O3 | Say what to expect: how AI-assisted code differs from human-written code | empirical comparisons |
| O4 | Choose statistical tests for comparing cohorts | Kruskal-Wallis, Mann-Whitney, Holm correction |

## Hypothesised contribution

Repository-level evidence on student projects: three cohorts held to the same brief and the
same CI quality gate, measured with the same metric suite, so that a change in code size can
be told apart from a change in how complex or maintainable the code is. Earlier comparisons
measure single functions or snippets, or open-source repositories that chose to adopt a tool.

## Chapter 2 section map

| Section | Topic | Key concerns |
|---|---|---|
| 2.2 | Software metrics (`metric`) | the metrics RQ1 measures, their validity and thresholds |
| 2.3 | Feature selection (`fs`) | why these metrics and not others |
| 2.4 | AI-assisted development (`vibe`) | adoption of AI coding tools; cohort year as a proxy |
| 2.5 | AI vs human code (`aiqa`) | empirical comparisons of the quality of AI-assisted and human-written code: what to expect in RQ1 |
| 2.6 | Gaps | what earlier work has not done, which this thesis does |

## Topic codes

| Code | Meaning |
|---|---|
| `metric` | software metrics: definitions, validity, thresholds |
| `fs` | feature selection and dimensionality reduction for metrics |
| `vibe` | AI-assisted development, adoption and usage |
| `aiqa` | quality of AI-assisted code compared with human-written code |

## Relevance dimensions

Each summary scores 0-5 on each dimension: 5 is core and directly reusable, 3 is useful
background, 1 is a keyword match only, 0 is absent.

| Dimension | What scores high |
|---|---|
| Metrics | measures code with structural metrics (complexity, size, Maintainability Index, Halstead) |
| AI adoption | studies how developers adopt or use AI coding tools in real projects |
| AI vs human | compares the quality of AI-assisted and human-written code |
| Design | compares groups or periods with statistical tests a cohort comparison can reuse |
| Python | studies Python code specifically |

Verdict from the total (of 25): CRITICAL 18 or more, HIGH 13 to 17, MEDIUM 8 to 12,
LOW 7 or less.

## Search queries

Tier 1, core: the exact intersection of this thesis.

```
search_semantic("AI-assisted code quality complexity maintainability empirical", year="2022-")
```

Tier 2, technical: individual techniques, tools and patterns.

```
search_semantic("cyclomatic complexity maintainability index Python repositories", year="2018-")
```

Tier 3, broad: surrounding field, foundations and surveys.

```
search_semantic("software metrics validity survey", year="2015-")
```

## Inclusion and exclusion

**Include:** published 2018 or later, except seminal works; peer-reviewed, or a preprint
with citations and a method section; bears on one of the sections; books for definitions only.

**Exclude:** non-English; no method section, so opinion pieces and blog posts count as grey
literature only; superseded by a newer version from the same authors; vendor whitepapers.

## Known foundational gaps

| Sub-topic | Expected work | Status |
|---|---|---|
| Maintainability Index | Coleman et al. 1994 | have |
| Cyclomatic complexity | McCabe 1976 | have |
