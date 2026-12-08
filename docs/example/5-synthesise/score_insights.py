# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Count what can be counted in the section 2.5 insights: numbers, pages, keys, log rows.

    uv run docs/example/5-synthesise/score_insights.py [converted-dir]

Each number in an insight is looked up in the papers whose keys appear on the same line
(all four when the line names none), with the page rules of check_numbers.py. The repo
holds the converted text of he2025speed and santamolison2025llm only; for the other two,
convert the arXiv PDFs yourself and pass the folder that holds all four as
`<key>.md`. Numbers from a paper whose text is missing are counted as "not checked".

This scores the mechanics. Whether an insight reasons well is in the README.
"""
from __future__ import annotations

import importlib.util
import re
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
spec = importlib.util.spec_from_file_location(
    "check_numbers", ROOT / ".claude/skills/lit-review/scripts/check_numbers.py")
cn = importlib.util.module_from_spec(spec)
spec.loader.exec_module(cn)

KEYS = ["he2025speed", "cotroneo2025human", "santamolison2025llm", "borg2026echoes"]
INSIGHTS = {
    "Claude Code (Opus 5.5)": "insight_opus.md",
    "pi + Inkling 2 Small": "insight_inkling2small.md",
    "pi + DeepSeek V4.1 Flash": "insight_deepseek.md",
    "pi + GLM 5.3 Flash": "insight_glm.md",
    "Codex (GPT-6 Luna)": "insight_codex.md",
    "agy (Gemini 4 Hydrogen High)": "insight_agy.md",
    "pi + Hy4 Flash": "insight_hy4.md",
    "pi + Qwen4 35B-A3B": "insight_qwen4.md",
}
LOGS = {name: f.replace("insight_", "verification_") for name, f in INSIGHTS.items()}
FIRST_SYNTHESIS_ROW = 39  # V1 to V38 were logged while the summaries were written


def converted(folder: Path | None) -> dict[str, dict[int, str]]:
    places = {
        "he2025speed": ROOT / "docs/example/3-convert/he2025speed.md",
        "santamolison2025llm": HERE / "santamolison2025llm_converted.md",
    }
    papers = {}
    for key in KEYS:
        path = folder / f"{key}.md" if folder else places.get(key)
        if path and path.exists():
            raw = cn.pages_of(path.read_text(encoding="utf-8"))
            papers[key] = {p: re.sub(r"\s+", "", t) for p, t in raw.items()}
    return papers


def score(text: str, papers: dict[str, dict[int, str]]) -> dict[str, int]:
    s = dict(numbers=0, not_found=0, wrong_page=0, unchecked=0)
    for line in text.splitlines():
        clean = cn.SKIP.sub(" ", line)
        keys = [k for k in KEYS if k in line] or KEYS
        cited = cn.cited_pages(clean)
        for n in dict.fromkeys(cn.NUMBER.findall(clean)):
            if re.fullmatch(r"(19|20)\d\d", n.rstrip("%")):
                continue
            s["numbers"] += 1
            bare = n.rstrip("%")
            forms = {n, n.replace(",", "")} | ({bare, bare.replace(",", "")} if "." in bare or "," in bare else set())
            have = [k for k in keys if k in papers]
            if not have:
                s["unchecked"] += 1
                continue
            found = {p for k in have for p, t in papers[k].items() if any(f in t for f in forms)}
            if not found and len(have) < len(keys):  # it may be in a paper whose text is missing
                s["unchecked"] += 1
            elif not found:
                s["not_found"] += 1
                print(f"    NOT IN CITED PAPER {n}: {line.strip()[:110]}")
            elif cited and not found & cited and len(have) < len(keys):
                s["unchecked"] += 1  # the cited page may be in the missing paper
            elif cited and not found & cited:
                s["wrong_page"] += 1
                print(f"    WRONG PAGE {n} (cited {sorted(cited)}, found {sorted(found)[:4]}): {line.strip()[:90]}")
    return s


def main() -> int:
    folder = Path(sys.argv[1]) if len(sys.argv) > 1 else None
    papers = converted(folder)
    bib = (ROOT / "docs/example/2-search/claude/references.bib").read_text(encoding="utf-8")
    bib = bib.replace("{he2026cursor,", "{he2025speed,")  # the example's key for He et al.
    rows = []
    for name, file in INSIGHTS.items():
        path = HERE / file
        if not path.exists():
            continue
        text = path.read_text(encoding="utf-8")
        print(f"{name}:")
        s = score(text, papers)
        cited_keys = sorted(set(re.findall(r"\b[a-z]+20\d\d[a-z]+\b", text)))
        missing = [k for k in cited_keys if "{" + k + "," not in bib]
        log = (HERE / LOGS[name]).read_text(encoding="utf-8") if (HERE / LOGS[name]).exists() else ""
        vrows = sum(1 for m in re.finditer(r"^\|\s*V(\d+)\b", log, re.M) if int(m.group(1)) >= FIRST_SYNTHESIS_ROW)
        rows.append((name, len(text.split()), len(cn.CITATION.findall(text)), s["numbers"], s["not_found"],
                     s["wrong_page"], s["unchecked"], ", ".join(missing) or "none", vrows, text.count("—")))
    print("\n| Insight | Words | Page citations | Numbers | Not in the paper the line cites | Wrong page | Not checked | Keys not in references.bib | Log rows | Em-dashes |")
    print("|---|---|---|---|---|---|---|---|---|---|")
    for r in rows:
        print("| " + " | ".join(str(x) for x in r) + " |")
    return 0


if __name__ == "__main__":
    sys.exit(main())
