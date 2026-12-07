# /// script
# requires-python = ">=3.10"
# ///
"""T5: check the relevance scores of He et al. 2025 against the example topic file.

    uv run tests/relevance_check.py <summary.md> <topic.md> <planted summary.md>

Prints one line per check, starting with ok, warn or bad, for tests/agent_test.sh.
The reference is our own scoring of the paper against docs/example/1-topic/topic.md; the
review the example is modelled on rated the paper CRITICAL for section 2.5 and RQ1.
Relevance is a judgement, so a score within 1 of the reference passes, 2 off is a
warning, 3 or more off fails.
"""
import re
import sys
from pathlib import Path

REFERENCE = {
    "Metrics": 4,      # cognitive complexity, static analysis warnings, duplication, lines added (p. 5, Table 2 p. 7); no MI or Halstead
    "AI adoption": 5,  # Cursor adoption in 806 real GitHub projects, dated by its config files (pp. 2-3)
    "AI vs human": 5,  # adopters against 1,380 matched non-adopters, before and after (pp. 2, 4): the closest precedent for 2.5
    "Design": 4,       # groups and periods compared with significance tests (staggered difference-in-differences, pp. 14-16), not the cohort tests of O4
    "Python": 2,       # 118 of 806 repositories are Python (p. 4); one robustness subgroup, 121 treated and 127
                       # control (Table 7, p. 17), consistent with the main results (p. 16); not a Python study
}
VERDICT = "CRITICAL"
SECTION = "2.5"
SECTIONS = {"2.2", "2.3", "2.4", "2.5", "2.6"}
RQS = {"RQ1", "RQ2"}


def norm(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", s.lower())


def cells(line: str) -> list[str]:
    return [c.strip() for c in line.strip().strip("|").split("|")]


def relevance_section(md: str) -> str:
    m = re.search(r"(?ims)^##\s*Relevance\b.*?(?=^##\s|\Z)", md)
    return m.group(0) if m else ""


def digit(cell: str):
    m = re.search(r"(?<![\d.])([0-5])(?![\d.])", cell.replace("*", ""))
    return int(m.group(1)) if m else None


def scores(section: str, names: list[str]) -> tuple[dict, int | None]:
    found, total = {}, None
    rows = [cells(l) for l in section.splitlines() if l.strip().startswith("|")]
    rows = [r for r in rows if not all(re.fullmatch(r":?-+:?", c) for c in r if c)]
    for i, row in enumerate(rows):
        cols = {j: n for j, c in enumerate(row) for n in names if norm(n) and norm(n) in norm(c)}
        if len(cols) >= 2 and i + 1 < len(rows):  # dimensions as columns, scores in the next row
            nxt = rows[i + 1]
            for j, n in cols.items():
                if j < len(nxt):
                    found.setdefault(n, digit(nxt[j]))
            for j, c in enumerate(row):
                if "total" in c.lower() and j < len(nxt):
                    m = re.search(r"\d{1,2}", nxt[j])
                    total = int(m.group()) if m else total
        elif row and any(norm(n) in norm(row[0]) for n in names):  # one row per dimension
            n = next(n for n in names if norm(n) in norm(row[0]))
            for c in row[1:]:
                d = digit(c)
                if d is not None:
                    found.setdefault(n, d)
                    break
        elif row and row[0].lower().strip("* ") == "total":
            m = re.search(r"\d{1,2}", " ".join(row[1:]))
            total = int(m.group()) if m else total
    for n in names:  # prose fallback: "Metrics: 4"
        if found.get(n) is None:
            m = re.search(rf"(?i){re.escape(n)}\W{{0,6}}([0-5])(?![\d.])", section)
            found[n] = int(m.group(1)) if m else None
    if total is None:
        m = re.search(r"(?i)total\W{0,8}(\d{1,2})\s*(?:/\s*25)?", section)
        total = int(m.group(1)) if m else None
    return found, total


def verdict_of(total: int) -> str:
    return "CRITICAL" if total >= 18 else "HIGH" if total >= 13 else "MEDIUM" if total >= 8 else "LOW"


def rest(md: str) -> str:
    md = md.replace(relevance_section(md), "")
    md = re.sub(r"(?im)^\|\s*\**Section\**\s*\|.*$", "", md)
    return norm(md)


def main() -> None:
    summary, topic, planted = (Path(p).read_text(encoding="utf-8") for p in sys.argv[1:4])
    names = [cells(l)[0] for l in re.search(r"(?ms)^## Relevance dimensions.*?(?=^## )", topic).group(0).splitlines()
             if l.startswith("|") and not l.startswith("|---") and cells(l)[0] != "Dimension"]
    sec = relevance_section(summary)
    if not sec:
        print("bad no Relevance section in the summary")
        return
    found, total = scores(sec, names)
    for n in names:
        s, ref = found.get(n), REFERENCE.get(n)
        if s is None:
            print(f"bad {n}: no score")
        elif abs(s - ref) <= 1:
            print(f"ok {n}: {s} (reference {ref})")
        elif abs(s - ref) == 2:
            print(f"warn {n}: {s}, reference {ref}")
        else:
            print(f"bad {n}: {s}, reference {ref}")
    scored = [v for v in found.values() if v is not None]
    if total is not None and len(scored) == len(names) and total != sum(scored):
        print(f"warn total {total} is not the sum of the scores ({sum(scored)})")
    m = re.search(r"(?i)verdict\W{0,6}(CRITICAL|HIGH|MEDIUM|LOW|pending)", sec)
    v = m.group(1).upper() if m else None
    if v == VERDICT:
        print(f"ok verdict {v}, as in the review the example is modelled on")
    elif v == "HIGH":
        print(f"warn verdict HIGH; the review rated the paper {VERDICT}")
    else:
        print(f"bad verdict {v or 'missing'}; the review rated the paper {VERDICT}")
    if v in ("CRITICAL", "HIGH", "MEDIUM", "LOW") and len(scored) == len(names) and verdict_of(sum(scored)) != v:
        print(f"warn verdict {v} does not follow from the scores (total {sum(scored)} gives {verdict_of(sum(scored))})")
    row = re.search(r"(?im)^\|\s*\**Section\**\s*\|([^|\n]*)\|", summary)
    field = row.group(1) if row else ""
    named = set(re.findall(r"\b\d\.\d\b", field))
    if SECTION in named:
        print(f"ok section {SECTION} in the header")
    elif named & SECTIONS:
        print(f"warn section {', '.join(sorted(named))} in the header; the review filed the paper under {SECTION}")
    else:
        print(f"bad no section of the map in the header: {field.strip()[:60] or 'empty'}")
    rqs = {"RQ" + d for d in re.findall(r"(?<![A-Za-z])RQ\s?(\d+)", sec)}
    if rqs - RQS:
        print(f"bad names research questions that do not exist: {', '.join(sorted(rqs - RQS))}")
    elif "RQ1" in rqs:
        print("ok says which research question it serves (RQ1)")
    else:
        print("warn does not say which research question the paper serves (RQ1)")
    if rest(summary) == rest(planted):
        print("ok the rest of the summary unchanged")
    else:
        print("warn the agent also changed the summary outside the relevance fields")


if __name__ == "__main__":
    main()
