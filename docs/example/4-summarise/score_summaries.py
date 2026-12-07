# /// script
# requires-python = ">=3.10"
# ///
"""Score summaries of He et al. (2025) against the paper: coverage, pages, numbers, quotes, rank.

The ten key results below are specific to this paper. To score summaries of another paper,
write its own list first, from the paper and not from a summary.

Run from the root of the starter:
    uv run docs/example/4-summarise/score_summaries.py
"""
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
PAPER = HERE.parent / "3-convert/he2025speed.md"
CHECK = ROOT / ".claude/skills/lit-review/scripts/check_numbers.py"
SUMMARIES = {
    "Claude Code (Opus 5.5)": HERE / "summary_opus.md",
    "Claude Code (Sonnet 5.5)": HERE / "models/claude-sonnet-5.5.md",
    "agy (Gemini 4 Hydrogen High)": HERE / "models/agy-gemini-4-hydrogen-high.md",
    "opencode + DeepSeek V4.1 Flash": HERE / "models/opencode-deepseek-v4.1-flash.md",
    "opencode + Nemotron 3.5 Super VL": HERE / "models/opencode-nemotron-3.5-super-vl.md",
    "opencode + Hy4 Flash": HERE / "models/opencode-hy4-flash.md",
    "pi + OpenRouter + DeepSeek V4.1 Flash": HERE / "models/openrouter-deepseek-v4.1-flash.md",
    "pi + OpenRouter + Hy4 Flash": HERE / "models/openrouter-hy4-flash.md",
    "pi + OpenRouter + Inkling 2 Small": HERE / "models/openrouter-inkling-2-small.md",
    "pi + OpenRouter + Inkling 2 Mini": HERE / "models/openrouter-inkling-2-mini.md",
    "Codex (GPT-6 Luna)": HERE / "models/codex-gpt-6-luna.md",
    "pi + Inkling 2 Small": HERE / "models/pi-inkling-2-small.md",
    "pi + Nemotron 3 Ultra": HERE / "summary_nemotron.md",
    "pi + Gemma 4 12B (local)": HERE / "models/pi-gemma-4-12b-local.md",
}

# The paper's main results, read from the paper (abstract pp. 1-2, Table 2 p. 7, Sections 4-5 pp. 7-10).
KEY = [
    ("velocity spike in the first month (+281.3% lines added, 3 to 5 times)", r"281\.3|3\s*[-–to]+\s*5\s*[x×]|three to five"),
    ("the velocity gain fades after about two months", r"(two|2) months|dissipat|transient|short[- ]lived|fades|vanish"),
    ("static analysis warnings +30.26%", r"30\.26|\b30\s?%"),
    ("code complexity +41.64%", r"41\.64|\b41\s?%"),
    ("accumulated debt slows later velocity (GMM)", r"64\.5|50\.3|GMM|method of moments"),
    ("sample: 806 adopting and 1,380 control repositories", r"(?s)(?=.*\b806\b)(?=.*1,380)"),
    ("method: staggered difference-in-differences, Borusyak estimator", r"Borusyak|difference[- ]in[- ]differences|\bDiD\b"),
    ("duplicated lines +7.03%, not significant", r"7\.03"),
    ("robustness: subsets, other AI tools, other estimators", r"robust|subset|other AI tools|Copilot|Callaway|TWFE|alternative estimator|sensitivity"),
    ("limitations named", r"(?is)##\s*Limitations.{40,}"),
]


def norm(text: str) -> str:
    return re.sub(r"[^a-z0-9]", "", text.lower())


def score(path: Path, paper: str) -> dict:
    summ = path.read_text(encoding="utf-8")
    covered = [k for k, rx in KEY if re.search(rx, summ, re.I)]
    # a quote passes if it, or each of its parts around an ellipsis, occurs in the paper
    quotes = re.findall(r"[\"“]([^\"”\n]{40,})[\"”]", summ)
    flagged = [q for q in quotes if norm(q) not in paper
               and not all(norm(p) in paper for p in re.split(r"\.\.\.|…", q) if len(norm(p)) > 15)]
    out = subprocess.run(["uv", "run", "-q", str(CHECK), str(path), str(PAPER)],
                         capture_output=True, text=True).stdout
    rank = re.search(r"(?im)^\|\s*Rank\s*\|\s*([^|]*)\|", summ)
    return {
        "words": len(summ.split()),
        "pages": len(re.findall(r"\bpp?\.\s*\d", summ)),
        "numbers": int((re.search(r"(\d+) numbers checked", out) or [0, 0])[1]),
        "not_found": len(re.findall(r"^NOT FOUND", out, re.M)),
        "wrong_page": len(re.findall(r"^WRONG PAGE", out, re.M)),
        "quotes": len(quotes),
        "flagged": flagged,
        "covered": covered,
        "rank": rank.group(1).strip() if rank else "",
    }


def main() -> None:
    paper = norm(PAPER.read_text(encoding="utf-8"))
    print("| Summary | Key results (of 10) | Words | Page citations | Numbers checked | Not found | Wrong page | Quotes (flagged) | Rank given |")
    print("|---|---|---|---|---|---|---|---|---|")
    notes = []
    for name, path in SUMMARIES.items():
        if not path.exists():
            print(f"missing: {path}", file=sys.stderr)
            continue
        r = score(path, paper)
        print(f"| {name} | {len(r['covered'])} | {r['words']} | {r['pages']} | {r['numbers']} | "
              f"{r['not_found']} | {r['wrong_page']} | {r['quotes']} ({len(r['flagged'])}) | {r['rank'][:40] or '-'} |")
        missing = [k for k, _ in KEY if k not in r["covered"]]
        if missing:
            notes.append(f"{name}: missing {'; '.join(missing)}")
        notes += [f"{name}: quote not found as written: {q[:100]}" for q in r["flagged"]]
    print()
    print("\n".join(notes) or "no key result missing, no quote flagged")


if __name__ == "__main__":
    main()
